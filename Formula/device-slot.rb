class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.0/device-slot_v0.3.0_darwin_arm64.tar.gz"
      sha256 "cb25c2e3a31e1c5b86ca01e23c2417cd257edf4d2f7daef0c2a272c1820233a5"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.0/device-slot_v0.3.0_darwin_amd64.tar.gz"
      sha256 "fd8b6647bbb2cd5fd81e650037e51f6923cb60c2d60e3edcde0aafe2c439c753"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.0/device-slot_v0.3.0_linux_arm64.tar.gz"
      sha256 "518c536c9ef3560957f7a1e2513c1b694e7cca454d052db2c2b18db54d315793"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.0/device-slot_v0.3.0_linux_amd64.tar.gz"
      sha256 "90a502a14b5fcac556698a9e91bed8fc3559574c4e71687db310a14c4ddbac39"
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
