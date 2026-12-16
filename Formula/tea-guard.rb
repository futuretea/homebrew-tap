class TeaGuard < Formula
  desc "Cross-language repository entropy control and architecture gate CLI"
  homepage "https://github.com/futuretea/tea-guard"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.0/tea-guard-v0.10.0-darwin-arm64.tar.gz"
      sha256 "1ca87fd9e8148d41fe185089fd464167fe83c6860178577de9e02e8decbd5a31"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.0/tea-guard-v0.10.0-darwin-x64.tar.gz"
      sha256 "043d402d96fb1fe3f926cae9967a6bc4ff744b106ac0bbfd52e302cef0974d8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.0/tea-guard-v0.10.0-linux-arm64-gnu.tar.gz"
      sha256 "1745081f3958a6510e7e19db6e223f89513ac7f5cfa6b8534c3836e58c9f49d1"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.0/tea-guard-v0.10.0-linux-x64-gnu.tar.gz"
      sha256 "1675a7dbe2e72e10107dcfa2da43fa60c453ae3af0a9b5e7e005caee58a7ed9f"
    end
  end

  def install
    bin.install "tea-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-guard --version")
  end
end
