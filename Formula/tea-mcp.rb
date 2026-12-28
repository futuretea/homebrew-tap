class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "268aeb05f8e192e0b82b74f566584388b7471a74b29fb6f25130b8e0708d6ea9"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "d91600eb7151f431736824f8447f867cf2ca3504b1c85f9d19c7e9813885b7f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7eaf37d08dd5a39ff65f97721ef7d6c707401ee19f3bd130bf639d460de42826"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f17e18520297e42182d608bb2855333b98a53b887a1dfec07cc5a2d6343ae0a5"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
