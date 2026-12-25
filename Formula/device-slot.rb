class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.0.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.0/device-slot_v3.0.0_darwin_arm64.tar.gz"
      sha256 "7d93d03fe77d7a07be1730aea0c85a1c5aa6f1c9c453b2c6205ac3690e026cf5"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.0/device-slot_v3.0.0_darwin_amd64.tar.gz"
      sha256 "434a83006f7f9cf0c16c18bbd24184660facc78d1d44af709c915aa694183140"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.0/device-slot_v3.0.0_linux_arm64.tar.gz"
      sha256 "1bcd99243570b2a2d3b80dc1bac47c364a514e74f8d7590e9de2fadfffc0221e"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.0/device-slot_v3.0.0_linux_amd64.tar.gz"
      sha256 "7f18414b5d2b8a5bea16415e86d4c5cfdb270f46e01ad858c9baf360d55b1862"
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
