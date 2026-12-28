class TeaMemory < Formula
  desc "Local semantic memory service and CLI for AI coding agents"
  homepage "https://github.com/futuretea/tea-memory"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.4/tea-memory-v0.2.4-darwin-arm64.tar.gz"
      sha256 "cc03228a8a99b9cc01faddf5b56eee71134222bd0b76bbe4986dae7667a444f9"
    end

    on_intel do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.4/tea-memory-v0.2.4-darwin-x64.tar.gz"
      sha256 "52fb0b6519af4e511fc9ced16aabd78c8a207f7ac0f1e8be89d342ee638d65a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.4/tea-memory-v0.2.4-linux-arm64.tar.gz"
      sha256 "af81a84f01a1e9c0bf981bc9a8bc040cd6bb5c1430c4a1727f0aa84d799919fa"
    end

    on_intel do
      url "https://github.com/futuretea/tea-memory/releases/download/v0.2.4/tea-memory-v0.2.4-linux-x64.tar.gz"
      sha256 "2606922c8803cb923fabeaca88512c8694597c3b152aeeca8c7293398f58f80d"
    end
  end

  def install
    bin.install "tea-memory"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-memory --version")
  end
end
