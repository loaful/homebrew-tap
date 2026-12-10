class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.8.2"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.2/device-slot_v0.8.2_darwin_arm64.tar.gz"
      sha256 "ebb656d8160237b705f361797584fc0ef526abeb2025158b9ece22693bb64f86"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.2/device-slot_v0.8.2_darwin_amd64.tar.gz"
      sha256 "bc00ba9cf65433d3d90de203cab00ce991807472ffe7ceabf46a59ad8217f139"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.2/device-slot_v0.8.2_linux_arm64.tar.gz"
      sha256 "a24058d6f15f9fd47fc688b1b09fa279b6046336b420e64f7820098b60d4c089"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.2/device-slot_v0.8.2_linux_amd64.tar.gz"
      sha256 "ccb95ad1e45b77d123dd8d5ba8568951085ce925d101a0898af8b83c5fe2c358"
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
