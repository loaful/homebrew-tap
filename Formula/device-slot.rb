class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_darwin_arm64.tar.gz"
      sha256 "693d2f150ccc85ce29f259cb5805b6aa98c818397c0ad70f2249d56c7f09bf9e"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_darwin_amd64.tar.gz"
      sha256 "7bae563e6711bd3f3dc0c7588db67aca2bfc3405f1087626d0723909dd69e0d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_linux_arm64.tar.gz"
      sha256 "22698907b59fb5495a86a6a9ef2e62a87fdc98227d79fcaa2b7ff88ca736c435"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_linux_amd64.tar.gz"
      sha256 "65aeec5d5aa9f02a0d6fbd133264bd0958b5f0b25b5a0a50f764028ae4ee7369"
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
