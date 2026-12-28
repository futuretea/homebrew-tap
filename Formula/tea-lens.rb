class TeaLens < Formula
  desc "Symbol-first code intelligence CLI and LSP daemon for AI coding agents"
  homepage "https://github.com/futuretea/tea-lens"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.2.2/tea-lens-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "d719b205b08e70dfa0bacdbc9553a390efae7962d6528fac0b820d7dd68d1544"
    end

    on_intel do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.2.2/tea-lens-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "ae7bee639a81c48f6d6a12ac6f659042a5e59f10741b16dc4aa960b1d7c08034"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.2.2/tea-lens-v0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f02cd0bb64312a5bc3587f461dfdbe724ee0a6f09dca766880f4d81963600228"
    end

    on_intel do
      url "https://github.com/futuretea/tea-lens/releases/download/v0.2.2/tea-lens-v0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26fa59f34e11351751e07b490f694691c651ca7c8d3f02fd55968bf83a3b53b9"
    end
  end

  def install
    bin.install "tea-lens"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-lens --version")
  end
end
