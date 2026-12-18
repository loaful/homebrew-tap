class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v1.0.0/device-slot_v1.0.0_darwin_arm64.tar.gz"
      sha256 "03d17dc21dbb196c84fc484a8ec7f48998dda8b10367bb6235a0ceb066a0f334"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v1.0.0/device-slot_v1.0.0_darwin_amd64.tar.gz"
      sha256 "73607578b88adfe2c58c0706c95b8b6dc502e69ac30a21ef45a6dc1329b0dd56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v1.0.0/device-slot_v1.0.0_linux_arm64.tar.gz"
      sha256 "d77ecfeb223d400f8a2180d5f281917494909bcf7678b67457316972337e5e8f"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v1.0.0/device-slot_v1.0.0_linux_amd64.tar.gz"
      sha256 "d5feb17b1185e4c9117afd08ec709591e787cd4f0e824f947e957f7f56ae692d"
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
