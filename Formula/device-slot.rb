class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.3.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.3.0/device-slot_v2.3.0_darwin_arm64.tar.gz"
      sha256 "4c09cbb2fca3c67cb1c0367be6ebca0e32f37cc953debb3fe3e456c3de755f52"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.3.0/device-slot_v2.3.0_darwin_amd64.tar.gz"
      sha256 "d25a8e5d41f428ca7e66fab0532c451c170f95c94f4496e6720f7c9f1463429a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.3.0/device-slot_v2.3.0_linux_arm64.tar.gz"
      sha256 "328df6ec5b7bae59d802de8e7f76431450a92315c913022416c17855db6a91ec"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.3.0/device-slot_v2.3.0_linux_amd64.tar.gz"
      sha256 "386ebef2cf44da994412442be14ae2d59a7ff298afd3af13fbb1a334f3bf92f4"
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
