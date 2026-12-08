class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.4.0/device-slot_v0.4.0_darwin_arm64.tar.gz"
      sha256 "c1c55f07bb02f77c56f228319b0ab0b31ccb428abbed24509b5560ce7bc75c9d"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.4.0/device-slot_v0.4.0_darwin_amd64.tar.gz"
      sha256 "e13be5440ecc4d7aa0ea7968f88aabed704d9c8172600ad0bf639d45197ad9b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.4.0/device-slot_v0.4.0_linux_arm64.tar.gz"
      sha256 "ceb428ed8ccb15c5f0e61491db31ddc90ff431636cbf7b72b38cd65e2300e596"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.4.0/device-slot_v0.4.0_linux_amd64.tar.gz"
      sha256 "246d70fdcc6681e4c7aed244533845b349fe11b54780eea579d20494defbad5f"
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
