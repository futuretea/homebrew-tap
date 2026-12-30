class TeaMcpCredObot < Formula
  desc "Standalone Obot device-code credential provider plugin for tea-mcp"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-cred-obot-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "299f4eac8eec85d3f692041398a9f0b6808e8620edaa9cd0429fb1a1fbed7731"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-cred-obot-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "5a76f3c38efc15b62a9f55078976cdbd4be20d6e4044a6b9ac7dcabcfd517b1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-cred-obot-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44ca99ba8a78ff10792bf3900fb7efd94742ead440601cae0eb1018e0b371f78"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.6.2/tea-mcp-cred-obot-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f7d6f3a5d414fa469c4914885f5ec13ad7f04067ff2a96490b42e3e4646a667"
    end
  end

  def install
    bin.install "tea-mcp-cred-obot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp-cred-obot --version")
  end
end
