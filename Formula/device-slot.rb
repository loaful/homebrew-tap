class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.1/device-slot_v0.7.1_darwin_arm64.tar.gz"
      sha256 "f362b6aa7ca5c47715f4321020198ab5789433719b80cc0ef2cf1c84757cfc11"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.1/device-slot_v0.7.1_darwin_amd64.tar.gz"
      sha256 "8b34ef5b15192c93695c423957a9f7c35fb33332a5e2a8d7eb7d2e6bd258939e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.1/device-slot_v0.7.1_linux_arm64.tar.gz"
      sha256 "b80dd3b89e3930ec699d14a3facd68ac0f4f7263fec1c3009c07bab2e5455958"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.1/device-slot_v0.7.1_linux_amd64.tar.gz"
      sha256 "c7d3b1e5447605ccd46492cddf30cd8bdce67d13b1083761cd86461d13a2ac78"
    end
  end

  def install
    bin.install "device-slot"
  end

  def caveats
    <<~EOS
      Install the embedded agent skill (supports --dir <path> and --dry-run):
        device-slot skill install

      On environments with Claude Code where ~/.claude/skills does not exist yet:
        device-slot skill install --dir ~/.claude/skills
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/device-slot version --json")
    assert_match "device-slot", shell_output("#{bin}/device-slot skill show --pretty")
  end
end
