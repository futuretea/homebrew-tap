class TeaMemory < Formula
  desc "Local semantic memory service and CLI for AI coding agents"
  homepage "https://github.com/futuretea/tea-memory"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.3/tea-memory-v0.2.3-darwin-arm64.tar.gz"
      sha256 "e313ee9392896a8c7295824ea9c752275eaae6ea02d8f82d11f5c92f17c0cdbf"
    end

    on_intel do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.3/tea-memory-v0.2.3-darwin-x64.tar.gz"
      sha256 "6b8d483b8397e85bd92473bdc553146e57534cefa7b42db4a65f96f7396b9559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.3/tea-memory-v0.2.3-linux-arm64.tar.gz"
      sha256 "51a6d91bfe390db03cef8c58adee535290e0b434abe4b8663364679301b5bc1c"
    end

    on_intel do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.3/tea-memory-v0.2.3-linux-x64.tar.gz"
      sha256 "1c6ce6e91c6f183903654c2e07c0bd53cebeb024925e46017fcbb38a54b12fb5"
    end
  end

  def install
    bin.install "tea-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-memory --version")
  end
end
