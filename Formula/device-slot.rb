class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.0.1"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.1/device-slot_v2.0.1_darwin_arm64.tar.gz"
      sha256 "3b49dd17e29294a34954e26fd3a11b59ae72e05b48c1e69390ecb593c06af7f0"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.1/device-slot_v2.0.1_darwin_amd64.tar.gz"
      sha256 "a20ca38fecd7d216eee85f86cd4c04580cdc6c80acd47d32622a8d1b5a12270e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.1/device-slot_v2.0.1_linux_arm64.tar.gz"
      sha256 "32096ffd5e2fea6a8b9ac031b31b7bf0aa1e7747c791c9744ad3975a020aa0ce"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.1/device-slot_v2.0.1_linux_amd64.tar.gz"
      sha256 "11ea3287688050d2bbb6c13aa8a426ea62800e0d769ee770e0fc7b3d98e75761"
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
