class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.2.0/device-slot_v0.2.0_darwin_arm64.tar.gz"
      sha256 "c6e6663ec2ac5fb562854490c7cc331bf2b9bb49af633cff800d179ef29360c4"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.2.0/device-slot_v0.2.0_darwin_amd64.tar.gz"
      sha256 "12bf77c983df2a7bf7b30e6470cc1a7624985a3451851f39c2544a00b8f22ed2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.2.0/device-slot_v0.2.0_linux_arm64.tar.gz"
      sha256 "8b8ca820f58f97cf3ac07b71ab2947b7379e34fd7713a02aea347a10889c2c08"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.2.0/device-slot_v0.2.0_linux_amd64.tar.gz"
      sha256 "bdc96f6edf56add8200d9b2603409991cfd09b4cff47ba08855864ae2f40ce7b"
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
