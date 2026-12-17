class TeaWorkflow < Formula
  desc "Declarative passive control-plane CLI for engineering delivery workflows"
  homepage "https://github.com/futuretea/tea-workflow"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.2.0/tea-workflow-v0.2.0-darwin-arm64.tar.gz"
      sha256 "f5a0c4e36254fe5e7a83cdacd33a0bd1dbadaa853efd4169eb318e84433a6aee"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.2.0/tea-workflow-v0.2.0-darwin-x64.tar.gz"
      sha256 "44df68356c7cac31d1bce8518daf49a57956c5eef39b7cd7906b9c6a596dccd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.2.0/tea-workflow-v0.2.0-linux-arm64-gnu.tar.gz"
      sha256 "44e2fdcf078f868821df4b3399f7e9739284141766c8414d1f04fad46b0b9ee8"
    end

    on_intel do
      url "https://github.com/futuretea/tea-workflow/releases/download/v0.2.0/tea-workflow-v0.2.0-linux-x64-gnu.tar.gz"
      sha256 "52aebb93b28045f908cfd30efb361f3d4fa066f0265c3f91b0e280295b368687"
    end
  end

  def install
    bin.install "tea-workflow"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-workflow --version")
  end
end
