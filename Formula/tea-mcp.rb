class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.3/tea-mcp-v0.1.3-aarch64-apple-darwin.tar.gz"
      sha256 "9aca491b89efbbf986bc58c4d586c4ae0fa399c8bba7340ba12398786faf3c9e"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.3/tea-mcp-v0.1.3-x86_64-apple-darwin.tar.gz"
      sha256 "181aba209f72c66cd9c8425c442924b1ca4abf96edf52594f5c4115675ab80b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.3/tea-mcp-v0.1.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "806cb4b5b9455fbb1b8efeff6010e531e7439df32e618ecc300244d73ddef37b"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.3/tea-mcp-v0.1.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6eb80e64b5d95ce7431556875e296f08ca04165e5082ac012f999b358c7415a3"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
