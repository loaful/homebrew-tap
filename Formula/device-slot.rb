class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.1.0/device-slot_v0.1.0_darwin_arm64.tar.gz"
      sha256 "82e5e25697e6da6568af95bd87a5433d784347bdba1b3ef0d550741344ae015a"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.1.0/device-slot_v0.1.0_darwin_amd64.tar.gz"
      sha256 "d83470860a3725a2e1109acdfa5604ea69e810e1892acbb42a76a3bf238be4b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.1.0/device-slot_v0.1.0_linux_arm64.tar.gz"
      sha256 "302b3b9a9e799ab4d413c9665cca91bf59709c7a20fafd3f11f40888867ea91f"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.1.0/device-slot_v0.1.0_linux_amd64.tar.gz"
      sha256 "a5e599e6c4238de2443c1280a67ee5f96e31fe8a7f8daaea7c2111e509852722"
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
