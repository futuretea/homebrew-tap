class TeaWorkflow < Formula
  desc "Declarative passive control-plane CLI for engineering delivery workflows"
  homepage "https://github.com/futuretea/tea-workflow"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.1.0/tea-workflow-v0.1.0-darwin-arm64.tar.gz"
      sha256 "0e2d992bc1cc0d3d755a5b031874c2e90c6500015da8861188097b0ec5d7305d"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.1.0/tea-workflow-v0.1.0-darwin-x64.tar.gz"
      sha256 "b98d7c052e143a5d1a599f920342c442bd41af26bde9a6a3161990ac85e8a978"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.1.0/tea-workflow-v0.1.0-linux-arm64-gnu.tar.gz"
      sha256 "887e7ad12f219225a329f3d41b550b5999bca060d1adb92462e2265edf794e70"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.1.0/tea-workflow-v0.1.0-linux-x64-gnu.tar.gz"
      sha256 "71f94dec25f6eca7b873e6e3dc0b36661b1e0c5bae15a59833b2137751d3fb9e"
    end
  end

  def install
    bin.install "tea-workflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-workflow --version")
  end
end
