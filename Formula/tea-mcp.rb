class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "a867ab523f66707eb3bd9f2c14508150f65633fc15372faa54f67f5eb5ec0246"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "9cd172bb5b892380b5b8acf50bf51ed2f71feef2a560d83508981464ca04c25d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3946740d5d1c2f6394d930f21586d1ea483e0fd60a0744f762039d1a18f750fc"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a01754c8f72071478c2ed7b7710ad1c3122d880a3bbdf483082348edb305c703"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
