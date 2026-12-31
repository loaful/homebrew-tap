class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.1.2"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.2/device-slot_v3.1.2_darwin_arm64.tar.gz"
      sha256 "0d643eaf5066dee60e12b2e631a8bb235adaa20a27d65e096e92e8fadb865e8c"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.2/device-slot_v3.1.2_darwin_amd64.tar.gz"
      sha256 "46a37fd5f3c56e4ee2b882b889521a7f29ecb7a06a1c1ca41759fcf6fb12e3a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.2/device-slot_v3.1.2_linux_arm64.tar.gz"
      sha256 "2a39a89d9e864324ab49c43963165db5299254f2dd92e94a799d5646c71f8e99"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.2/device-slot_v3.1.2_linux_amd64.tar.gz"
      sha256 "f67edb32854c4887c56035605c8d2e199736366b2c738430be4c8352843cf12f"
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
