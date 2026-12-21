class TeaWorkflow < Formula
  desc "Declarative passive control-plane CLI for engineering delivery workflows"
  homepage "https://github.com/futuretea/tea-workflow"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.2/tea-workflow-v0.3.2-darwin-arm64.tar.gz"
      sha256 "66fc5d111dd213af49e1d99f34d086470129cc652f982389136fd6a5aeb08f03"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.2/tea-workflow-v0.3.2-darwin-x64.tar.gz"
      sha256 "2550c198292777feadda4ddc4ea9095fd4390de64a76c2ff2499abd5fb62697b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.2/tea-workflow-v0.3.2-linux-arm64-gnu.tar.gz"
      sha256 "9f37ea52f0723d2b64670e18a65497e842d1374e0e793ded845248bd18ff5c4d"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.2/tea-workflow-v0.3.2-linux-x64-gnu.tar.gz"
      sha256 "36fd908b5e1e15ed59380b3a31dc8d94e3d8f7f7ff088ab41455138260061271"
    end
  end

  def install
    bin.install "tea-workflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-workflow --version")
  end
end
