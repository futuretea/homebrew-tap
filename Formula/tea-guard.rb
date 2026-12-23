class TeaGuard < Formula
  desc "Cross-language repository entropy control and architecture gate CLI"
  homepage "https://github.com/futuretea/tea-guard"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.11.0/tea-guard-v0.11.0-darwin-arm64.tar.gz"
      sha256 "54593a58e50adf07555349fec2a04bcb2f58c351bda79189be6be71dea002eec"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.11.0/tea-guard-v0.11.0-darwin-x64.tar.gz"
      sha256 "cd0237f32aab8187ebe428cb9625f0c7edfc1c3d05aafbac1c3238204ee977bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.11.0/tea-guard-v0.11.0-linux-arm64-gnu.tar.gz"
      sha256 "0b9c0635073fbeb169f8f4d8331aaa3cf89e58354272e841d3d178fd5d8c122b"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.11.0/tea-guard-v0.11.0-linux-x64-gnu.tar.gz"
      sha256 "9c3c9af67fd5c097d2e47f59d5c05a088ed450b101fb2895a5722fbf53a4b416"
    end
  end

  def install
    bin.install "tea-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-guard --version")
  end
end
