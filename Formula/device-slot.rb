class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.1.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.0/device-slot_v2.1.0_darwin_arm64.tar.gz"
      sha256 "985a100541d3d567f418bb523efecf358b2f9ed0551db52ca5df4afbad2f745c"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.0/device-slot_v2.1.0_darwin_amd64.tar.gz"
      sha256 "05e2330a185d2d69b46890caf5ef47ec8c8f649e97240f132679eeac3481cac4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.0/device-slot_v2.1.0_linux_arm64.tar.gz"
      sha256 "a74270517e51046b2bcfc8f42f8a8742b30b3e6b76ed6b615d0e0fed77a1f53b"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.1.0/device-slot_v2.1.0_linux_amd64.tar.gz"
      sha256 "9c00e99e457114534272314d37be9257a4c785079d709eaf52f2560a481c4e45"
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
