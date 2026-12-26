class TeaGuard < Formula
  desc "Cross-language repository entropy control and architecture gate CLI"
  homepage "https://github.com/futuretea/tea-guard"
  version "0.12.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.1/tea-guard-v0.12.1-darwin-arm64.tar.gz"
      sha256 "b5b8b27a8efc1aebe721b3b5fb72e4b1624c6de767bf48879119ca5614d496e6"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.1/tea-guard-v0.12.1-darwin-x64.tar.gz"
      sha256 "9d91b64d94cd9a3ee0bf1bb99e37567f34cbd0a6c162d40ca9cebb19ba5295dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.1/tea-guard-v0.12.1-linux-arm64-gnu.tar.gz"
      sha256 "4b314b33ed88c166ba7a39390318a97b0f6010063e02a2f1eb929b4a466afd41"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.1/tea-guard-v0.12.1-linux-x64-gnu.tar.gz"
      sha256 "9710b80ad77c35e262cdf56e26cc20f7d760ca0b5a71c345cd0ec35d2897ef43"
    end
  end

  def install
    bin.install "tea-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-guard --version")
  end
end
