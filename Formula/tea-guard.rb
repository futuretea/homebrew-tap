class TeaGuard < Formula
  desc "Cross-language repository entropy control and architecture gate CLI"
  homepage "https://github.com/futuretea/tea-guard"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.0/tea-guard-v0.12.0-darwin-arm64.tar.gz"
      sha256 "1c6189bbfd986c26202526756c20af41907d098f505a4a5641d13331aef73b62"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.0/tea-guard-v0.12.0-darwin-x64.tar.gz"
      sha256 "c567c38d595788604d779f6d8f721134902a8d26832ba50e28aa3fbadafb5912"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.0/tea-guard-v0.12.0-linux-arm64-gnu.tar.gz"
      sha256 "0bda311623c4a4547f4ec7cf936c9a8c57e92184dde922799c1625817b0e4c2d"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.12.0/tea-guard-v0.12.0-linux-x64-gnu.tar.gz"
      sha256 "52c88d7cecf10dd7d2af1f4fa6e65d56230cc0248330454b2bb332996980922f"
    end
  end

  def install
    bin.install "tea-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-guard --version")
  end
end
