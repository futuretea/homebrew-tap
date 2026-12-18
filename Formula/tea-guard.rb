class TeaGuard < Formula
  desc "Cross-language repository entropy control and architecture gate CLI"
  homepage "https://github.com/futuretea/tea-guard"
  version "0.10.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.1/tea-guard-v0.10.1-darwin-arm64.tar.gz"
      sha256 "c693292c65645f19c58de68d967906bde6bf4b0a1dc5296fed739f156564447a"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.1/tea-guard-v0.10.1-darwin-x64.tar.gz"
      sha256 "076fef10c4abe13ed1a04a46cc56dbf2e8109982093ddf9871bffeeaa192a879"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.1/tea-guard-v0.10.1-linux-arm64-gnu.tar.gz"
      sha256 "fc679b8a5eb1089c95e71858f487ac6ade5c267d584ba76c3c1b3d1c01dd8a89"
    end

    on_intel do
      url "https://github.com/futuretea/tea-guard/releases/download/v0.10.1/tea-guard-v0.10.1-linux-x64-gnu.tar.gz"
      sha256 "e5ba5b75fc9bd1fdfd7d1790deef70f33a112078084a71968a688a180e443cb8"
    end
  end

  def install
    bin.install "tea-guard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-guard --version")
  end
end
