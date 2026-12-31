class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.1.1"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.1/device-slot_v3.1.1_darwin_arm64.tar.gz"
      sha256 "9576cb0bfe124a03b5cc449b04d23249b73c4930489baa0f16e96799b21afe49"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.1/device-slot_v3.1.1_darwin_amd64.tar.gz"
      sha256 "5326a2c0341270605106599d7b3b12e640841c733787c45acd803dd2ebf2f7f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.1/device-slot_v3.1.1_linux_arm64.tar.gz"
      sha256 "69dfceb8c21baa5a3edcc5eeed5c8f5c2f9ab4ce520da80475b8986fa30e8f25"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.1/device-slot_v3.1.1_linux_amd64.tar.gz"
      sha256 "b60f22448f6e5215167cc80df7f76af37fcb990fca50c4f3d9f9aed51a493194"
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
