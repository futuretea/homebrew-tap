class TeaGuard < Formula
  desc "Cross-language repository entropy control and architecture gate CLI"
  homepage "https://github.com/futuretea/tea-guard"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.13.0/tea-guard-v0.13.0-darwin-arm64.tar.gz"
      sha256 "a3b40397b097f98e84256a0c612a4f6af8fb2941143fff1f9cdecdf986038708"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.13.0/tea-guard-v0.13.0-darwin-x64.tar.gz"
      sha256 "fdbd4f649ae0ab236f5bf8bfdbb2b5460eda06165889544d7a0d22bef60a3e4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.13.0/tea-guard-v0.13.0-linux-arm64-gnu.tar.gz"
      sha256 "2067af4322be7be77a671f971ef08052d5076bb1f42b2a938603b83a79ee492c"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.13.0/tea-guard-v0.13.0-linux-x64-gnu.tar.gz"
      sha256 "a46387fef8968947ae624bf0425c8ef318c884dd77291060190e9f8fabbc1731"
    end
  end

  def install
    bin.install "tea-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-guard --version")
  end
end
