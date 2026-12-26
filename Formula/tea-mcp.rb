class TeaMcp < Formula
  desc "Cross-platform Rust CLI client for the Model Context Protocol (MCP)"
  homepage "https://github.com/futuretea/tea-mcp"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.3.0/tea-mcp-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2e60160346e376192730c353fff28409cdb42cc56a3e74fc7bc8120125bf9df"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.3.0/tea-mcp-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "09eaf8cf32b628682668cb7f41b3e77c3d6f5885fb137484359af7e526d746d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.3.0/tea-mcp-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "256d20196f96d4e6ee98bac695408540289f145f688d6f8d5d05f4d8c7766d7c"
    end

    on_intel do
      url "https://github.com/futuretea/tea-mcp/releases/download/v0.3.0/tea-mcp-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1015f34af6c10d2599715f39233c95ed2ae29ee9fe1cb408ee21e2267595d0fd"
    end
  end

  def install
    bin.install "tea-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tea-mcp --version")
  end
end
