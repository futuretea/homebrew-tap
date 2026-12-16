class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.1/tea-mcp-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "9de44f76653c788faac4db0f67c923eba71d6fd556f444bfc150351ad3982757"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.1/tea-mcp-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "e51101f27d34a05576b5b4c9eea141e3014c16992808802baf122898eac5dff3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.1/tea-mcp-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dfae9d2d93209eff2b0ac7154119cd154b370652e1d3334e2d2cf04a784c8abf"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.1/tea-mcp-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c796f94a39ba9d1f82019bacd427d1d8a7d9d582a3ed5db88e199af6f97ddcc9"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
