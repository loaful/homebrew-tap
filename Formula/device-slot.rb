class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.0.1"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.1/device-slot_v3.0.1_darwin_arm64.tar.gz"
      sha256 "b0167413c91b358cb640ce61be632ae92031d17310114e5cf49290d57109df0f"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.1/device-slot_v3.0.1_darwin_amd64.tar.gz"
      sha256 "b8f7cc30397c79ae1c3948a59d48f5e2b27adcb759064968835341d2f721ef5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.1/device-slot_v3.0.1_linux_arm64.tar.gz"
      sha256 "bef82d40d05be39dca8b438c919002bd3d10e26d30c4341991c74d571a318ea9"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.1/device-slot_v3.0.1_linux_amd64.tar.gz"
      sha256 "e7ecd60745acca7ef062d1f0ed5429cce7d8a3b2daf44c2e64518127a36139e0"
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
