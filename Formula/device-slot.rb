class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.4.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.4.0/device-slot_v2.4.0_darwin_arm64.tar.gz"
      sha256 "315d70906bfa04ffadc7c4a124ab817745ce5a0760ff8020cf2384b009b22da0"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.4.0/device-slot_v2.4.0_darwin_amd64.tar.gz"
      sha256 "784a676a970ae0634f72da8f29f8d258b6cc093ed4c256d0bfffe1dba07d8d38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.4.0/device-slot_v2.4.0_linux_arm64.tar.gz"
      sha256 "499b661a4f1dcb1157c9b91f39bd7956a2e0bb1fa86ff977526b196306c2bf65"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.4.0/device-slot_v2.4.0_linux_amd64.tar.gz"
      sha256 "de38e4fb3a14b1867282ddffbf0e4f969cb2156c2bc280d1c2e1fdc28ffc1de8"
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
