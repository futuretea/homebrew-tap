class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.4.1/tea-mcp-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "576b2ffb30c4aadaa8cc3310fdfd06f9558caddb8c0f4ae0616b0b088110e5b8"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.4.1/tea-mcp-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "660a6ebf66dbb9ea96f86b43bf85586000ed6a866f078bd46081269bdcd1e8c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.4.1/tea-mcp-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79a9dd6e233306d01d64e1a04e0de46779dcb25acec690da2d8f64503f6488af"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.4.1/tea-mcp-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0efd9cf9d1ceda59626d25eff56155ba6d4ee44bae9a7300071ba1181577921d"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
