class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.2/tea-mcp-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "9ec96f770f902eb271c7619afec942841309b88d6bc82e5ceaec0cfd3477f8b1"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.2/tea-mcp-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "3a5e64e9b1017cf47418d0bada4e93f0a1e9e359c4fc2363f74104757942fceb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.2/tea-mcp-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cdea3bb3b4d0abe9ed68b96ca06483174ce1fb48c063c8e0bfa0f75325f391e0"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.1.2/tea-mcp-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43d8e21295fa88b5264eb05ead5265e46bdbacac3c7125820e61524291787b87"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
