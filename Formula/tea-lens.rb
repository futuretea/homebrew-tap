class TeaLens < Formula
  desc "Symbol-first code intelligence CLI and LSP daemon for AI coding agents"
  homepage "https://github.com/futuretea/tea-lens"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.3.0/tea-lens-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "dd71e611c72df60467a36205d78dedac83ee6954e8f93f9dc8d6c7fc5c90a314"
    end

    on_intel do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.3.0/tea-lens-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f325839e1f30c16ea1ca4d8a44e0c2cc2e077231b95e0a36dcc5beb2cffba389"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.3.0/tea-lens-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0eff49ced69da36028ae78b92ba3dc1b37b29e5c7e299f593d28494b158b6543"
    end

    on_intel do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.3.0/tea-lens-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2d595602e83ff156d71d25adafbceae5559454d3d163a736b5cd02a8c7e8682"
    end
  end

  def install
    bin.install "tea-lens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-lens --version")
  end
end
