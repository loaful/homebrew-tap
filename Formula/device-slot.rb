class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.1.1"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.1/device-slot_v2.1.1_darwin_arm64.tar.gz"
      sha256 "22a3abf07b2311d9d5bc303f32e0ecc25e1cee792f88c3286cac23dcb6502c34"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.1/device-slot_v2.1.1_darwin_amd64.tar.gz"
      sha256 "73c048f28de77ad35c599b54e8521b45151dffc1f638e8cc4e4dc58a0228ace1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.1/device-slot_v2.1.1_linux_arm64.tar.gz"
      sha256 "c7659c7d03bb22daa62423bf5a8d802c91bfe1442ba8763616b55cce4aff4373"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.1/device-slot_v2.1.1_linux_amd64.tar.gz"
      sha256 "37ec48b27026643fcf8b901d1a40d1713c91c9eccceddac60f446e574945fd0d"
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
