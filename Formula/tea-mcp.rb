class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.0/tea-mcp-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "cfe985e23a3d4eca1c6e15a880169c8188f55eb0f0ad71f08f4f6efc6f7e4ccb"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.0/tea-mcp-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "50447423b383512cbb6172c099b46363310da1ac8674e87d35b8745736ec320c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.0/tea-mcp-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8fa16b8b6b44aba5733cddb5ff6929d2337a6daeeb96820a66deae09c4f5159"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.0/tea-mcp-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58217fcb3354bdb305b3866eb9b07019ed3d61e7bdff036ba507bce553d6670e"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
