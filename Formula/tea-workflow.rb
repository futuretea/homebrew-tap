class TeaWorkflow < Formula
  desc "Declarative passive control-plane CLI for engineering delivery workflows"
  homepage "https://github.com/futuretea/tea-workflow"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.1/tea-workflow-v0.3.1-darwin-arm64.tar.gz"
      sha256 "8f7f0dc47b90d3a41e7733d17fb492f451ccce1b53041e8f17105923c63a8f33"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.1/tea-workflow-v0.3.1-darwin-x64.tar.gz"
      sha256 "77c7eec241eefcf637c83e26277e4661c88a30528a6f1a45f57754818925cf65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.1/tea-workflow-v0.3.1-linux-arm64-gnu.tar.gz"
      sha256 "a119c7e54a3c1dc76af0a7bda83fb44dcb94ba9d0a0ec0eb0c481ecd2557e626"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.3.1/tea-workflow-v0.3.1-linux-x64-gnu.tar.gz"
      sha256 "8566e986a274e426d649e4f0f4e6d3ff5fb8d99e17edae56ab0d76bf62f6bdd4"
    end
  end

  def install
    bin.install "tea-workflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-workflow --version")
  end
end
