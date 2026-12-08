class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.1/device-slot_v0.3.1_darwin_arm64.tar.gz"
      sha256 "4ea02776b050916a021a54fa632f04d37b8fdad1699df4f8ae8106468a740403"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.1/device-slot_v0.3.1_darwin_amd64.tar.gz"
      sha256 "0d9f602c70813936493a184e94bf6dece388d69b0a75456858d9dff2b080fd92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.1/device-slot_v0.3.1_linux_arm64.tar.gz"
      sha256 "0dd23cc56a6d57f6e6fecff0875d7d713907be3ddeeb256d24a28cd38a820b99"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.3.1/device-slot_v0.3.1_linux_amd64.tar.gz"
      sha256 "10d6f9d5813c61562b32bdc0d600c81bf9b6a0ca62867f74ca3340ef034c5bf1"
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
