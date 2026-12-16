#!/usr/bin/env node
"use strict";

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const ROOT_DIR = path.resolve(__dirname, "..");
const CATALOG_PATH = path.join(ROOT_DIR, "catalog.json");
const FORMULA_DIR = path.join(ROOT_DIR, "Formula");

const SHA256_RE = /^[0-9a-f]{64}$/;
const SEMVER_TAG_RE = /^v(\d+\.\d+\.\d+)$/;

function parseArgs(argv) {
  const opts = { only: null, tag: null, check: false };
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (arg === "--only") {
      opts.only = argv[++i];
      if (!opts.only) throw new Error("--only requires a formula name");
    } else if (arg === "--tag") {
      opts.tag = argv[++i];
      if (!opts.tag) throw new Error("--tag requires a release tag (e.g. v0.1.0)");
    } else if (arg === "--check") {
      opts.check = true;
    } else if (arg === "-h" || arg === "--help") {
      console.log("Usage: node scripts/sync-formulas.mjs [--only <name>] [--tag <vX.Y.Z>] [--check]");
      process.exit(0);
    } else {
      throw new Error(`Unknown argument: ${arg}`);
    }
  }
  if (opts.tag && !opts.only) {
    throw new Error("--tag requires --only <name>");
  }
  return opts;
}

function githubHeaders(accept = "application/vnd.github+json") {
  const headers = {
    Accept: accept,
    "User-Agent": "futuretea-homebrew-tap-sync",
  };
  const token = process.env.GITHUB_TOKEN || process.env.GH_TOKEN;
  if (token) {
    headers.Authorization = `Bearer ${token}`;
  }
  return headers;
}

async function fetchJson(url) {
  const res = await fetch(url, { headers: githubHeaders() });
  if (!res.ok) {
    throw new Error(`GitHub API request failed (${res.status}) for ${url}: ${await res.text()}`);
  }
  return res.json();
}

async function fetchText(url) {
  const res = await fetch(url, { headers: githubHeaders("application/octet-stream") });
  if (!res.ok) {
    throw new Error(`Download failed (${res.status}) for ${url}`);
  }
  return res.text();
}

async function fetchRelease(repo, explicitTag) {
  const endpoint = explicitTag
    ? `https://api.github.com/repos/${repo}/releases/tags/${encodeURIComponent(explicitTag)}`
    : `https://api.github.com/repos/${repo}/releases/latest`;
  const release = await fetchJson(endpoint);
  if (release.draft || release.prerelease) {
    throw new Error(`Refusing to publish draft or prerelease ${release.tag_name} for ${repo}`);
  }
  const match = SEMVER_TAG_RE.exec(release.tag_name || "");
  if (!match) {
    throw new Error(`Release tag '${release.tag_name}' for ${repo} does not match stable vX.Y.Z`);
  }
  return { release, tag: release.tag_name, version: match[1] };
}

function parseChecksums(raw) {
  const map = new Map();
  for (const line of raw.split(/\r?\n/)) {
    const trimmed = line.trim();
    if (!trimmed) continue;
    const m = /^([0-9a-fA-F]{64})\s+\*?(.+)$/.exec(trimmed);
    if (!m) {
      throw new Error(`Malformed SHA256SUMS line: ${trimmed}`);
    }
    const sha = m[1].toLowerCase();
    const filename = path.posix.basename(m[2].trim());
    map.set(filename, sha);
  }
  return map;
}

function resolvePlatformAsset(entry, tag, checksums, key) {
  const filename = entry.archives[key].replaceAll("{tag}", tag);
  const sha256 = checksums.get(filename);
  if (!sha256 || !SHA256_RE.test(sha256)) {
    throw new Error(`Missing or invalid SHA256 for ${entry.name} asset '${filename}'`);
  }
  const url = `https://github.com/${entry.repo}/releases/download/${tag}/${filename}`;
  return { url, sha256 };
}

function renderFormula(entry, version, assets) {
  return `class ${entry.className} < Formula
  desc "${entry.desc}"
  homepage "https://github.com/${entry.repo}"
  version "${version}"
  license "${entry.license}"

  on_macos do
    on_arm do
      url "${assets.darwin_arm64.url}"
      sha256 "${assets.darwin_arm64.sha256}"
    end

    on_intel do
      url "${assets.darwin_x64.url}"
      sha256 "${assets.darwin_x64.sha256}"
    end
  end

  on_linux do
    on_arm do
      url "${assets.linux_arm64.url}"
      sha256 "${assets.linux_arm64.sha256}"
    end

    on_intel do
      url "${assets.linux_x64.url}"
      sha256 "${assets.linux_x64.sha256}"
    end
  end

  def install
    bin.install "${entry.bin}"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/${entry.bin} --version")
  end
end
`;
}

async function main() {
  const opts = parseArgs(process.argv.slice(2));
  const catalog = JSON.parse(fs.readFileSync(CATALOG_PATH, "utf8"));
  const entries = opts.only
    ? catalog.formulas.filter((f) => f.name === opts.only)
    : catalog.formulas;

  if (entries.length === 0) {
    throw new Error(`No matching formula found in catalog.json for '${opts.only}'`);
  }

  fs.mkdirSync(FORMULA_DIR, { recursive: true });
  let drifted = false;

  for (const entry of entries) {
    const { release, tag, version } = await fetchRelease(entry.repo, opts.tag);
    const sumsAsset = (release.assets || []).find((a) => a.name === "SHA256SUMS.txt");
    if (!sumsAsset) {
      throw new Error(`Release ${tag} of ${entry.repo} is missing SHA256SUMS.txt`);
    }
    const sumsText = await fetchText(sumsAsset.browser_download_url);
    const checksums = parseChecksums(sumsText);

    const assets = {
      darwin_arm64: resolvePlatformAsset(entry, tag, checksums, "darwin_arm64"),
      darwin_x64: resolvePlatformAsset(entry, tag, checksums, "darwin_x64"),
      linux_arm64: resolvePlatformAsset(entry, tag, checksums, "linux_arm64"),
      linux_x64: resolvePlatformAsset(entry, tag, checksums, "linux_x64"),
    };

    const rendered = renderFormula(entry, version, assets);
    const outPath = path.join(FORMULA_DIR, `${entry.name}.rb`);
    const existing = fs.existsSync(outPath) ? fs.readFileSync(outPath, "utf8") : "";

    if (existing === rendered) {
      console.log(`OK (up to date): Formula/${entry.name}.rb @ ${version}`);
    } else if (opts.check) {
      console.error(`DRIFT: Formula/${entry.name}.rb differs from latest release ${version}`);
      drifted = true;
    } else {
      fs.writeFileSync(outPath, rendered, "utf8");
      console.log(`UPDATED: Formula/${entry.name}.rb -> ${version}`);
    }
  }

  if (drifted) {
    process.exit(1);
  }
}

main().catch((err) => {
  console.error(`Error: ${err.message}`);
  process.exit(1);
});
