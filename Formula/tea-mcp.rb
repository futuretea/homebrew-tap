class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.5.0/tea-mcp-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "db9f6041374d2ba5c6f33d585d8b59431cd9068b8f5babab5152a2b671cfa71d"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.5.0/tea-mcp-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6dc7e8b84414dc368d41ca811b77e6c3da0a4bdf330a2015651a3c60008b8df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.5.0/tea-mcp-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "327d25651c43309059a22b60914840034eeb70b597727e685e576060f3b26048"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.5.0/tea-mcp-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1a729f53df901c358ec8f4e2ad9295a5c7986ca65ab029d1453dfb8ea4dd3a5"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
