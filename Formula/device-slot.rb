class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.0/device-slot_v0.7.0_darwin_arm64.tar.gz"
      sha256 "776c76bf587b163f0da283854b351628b191ffaa967cbe35333a1994478cd8d2"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.0/device-slot_v0.7.0_darwin_amd64.tar.gz"
      sha256 "19fb24474649686143d733cc12d765e07c17a93d5c17f865c7c55763ae76eeea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.0/device-slot_v0.7.0_linux_arm64.tar.gz"
      sha256 "30a075502f6fce941064490085d296a5736c56051ed5482939fd877b6b96f3d7"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.7.0/device-slot_v0.7.0_linux_amd64.tar.gz"
      sha256 "09751d055cc450657ec90cde8b4cc47999938b45483f311b5b6a307f986676bb"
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
