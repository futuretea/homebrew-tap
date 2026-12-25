class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.2.0/tea-mcp-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "70c91a1b986c968b8a8919a727d282f74730a7cdaca7e4676e0a2a16677524c5"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.2.0/tea-mcp-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "36df59c43eb5c5867bd275459214550dccb69c68ae9b053dbdb8231857e1e23b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.2.0/tea-mcp-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d246e6cbcfafa56d8383ef8eb4a46c729ee35782557c4329d5991bd87ceeb1e7"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.2.0/tea-mcp-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a755521e8172c6a50dd6ac08b2bad9e6ecaf6b1115590cc9ec2d51abd9dba26"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
