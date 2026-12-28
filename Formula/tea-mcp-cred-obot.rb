class TeaMcpCredObot < Formula
  desc "Standalone Obot device-code credential provider plugin for tea-mcp"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-cred-obot-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "708f2e11f53584390b377506958df12218ceb3815788b1bcd90d1c74b963ceeb"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-cred-obot-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "96ad595007c931cd83c860eea1838a63de530ea9776fb3a57b31a2d5821f59ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-cred-obot-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e9fda00ba03b6de975f582966a9b6fe22fda14d0eda5d1736ca6407eaa1744d5"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.1/tea-mcp-cred-obot-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aad85ece112d0251f2ec3576a4125b68943be41df17e545d5c9f97279dc0529f"
    end
  end

  def install
    bin.install "tea-mcp-cred-obot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp-cred-obot --version")
  end
end
