class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.0/device-slot_v0.8.0_darwin_arm64.tar.gz"
      sha256 "72324c24145f23fade96ec933b1ebf313d109d8b7082beff18fa0fa84f18a526"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.0/device-slot_v0.8.0_darwin_amd64.tar.gz"
      sha256 "0689dbf512e206dbde0cf0d286b209067564def5190b74e56c8e88c5f221af3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.0/device-slot_v0.8.0_linux_arm64.tar.gz"
      sha256 "67b0a566a71fb096bfcc869341e3ffd1cec086f4f0fd4cff27339bae4453d782"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.8.0/device-slot_v0.8.0_linux_amd64.tar.gz"
      sha256 "2264b6ed7bedda5c55729eb2147a85ff737c27007c595c16a810af2c6d4fdae3"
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
