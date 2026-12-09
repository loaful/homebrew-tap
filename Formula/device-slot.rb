class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_darwin_arm64.tar.gz"
      sha256 "115f2a05967c831a4b5a904734dc92d83b9c571db6d479e1c7be135f76c51175"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_darwin_amd64.tar.gz"
      sha256 "3ec62b05e5732ff3927024abdca29dd19c81dc9fad8ed6d52a5e9d727cd228e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_linux_arm64.tar.gz"
      sha256 "e13c8a0c446edf2bbc3640cb9ef3685962eea0e6fb46978f3e5e0cdb18dc2a99"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.6.0/device-slot_v0.6.0_linux_amd64.tar.gz"
      sha256 "2f5ace71f7586293e8bcf8199004927f0e0eb46675a5140a469a643c809f23c5"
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
