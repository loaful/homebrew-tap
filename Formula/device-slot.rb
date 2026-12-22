class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.2.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.2.0/device-slot_v2.2.0_darwin_arm64.tar.gz"
      sha256 "f8c61a6e119fa9852cf55e56b4b18f0cde4b69ff9b4e2c7d80d0dfedd61ce68e"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.2.0/device-slot_v2.2.0_darwin_amd64.tar.gz"
      sha256 "c02209cf92e95b812a9b00f64cb5f8daa31b5b08e610a87e5afa1cd466fac626"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.2.0/device-slot_v2.2.0_linux_arm64.tar.gz"
      sha256 "2c47dea26cac826ecfd3483384c428b92bc10c19501a609fe5a325f13b5a16c4"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.2.0/device-slot_v2.2.0_linux_amd64.tar.gz"
      sha256 "182b00cb004dd060acafbb2c7f819d28c3cc44f145a88f26bb5126b719480bb6"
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
