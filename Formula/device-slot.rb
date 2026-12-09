class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote ADB bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.5.0/device-slot_v0.5.0_darwin_arm64.tar.gz"
      sha256 "b13da9c7784210159199554f0f93034fcc54d737eb9b663e2676a9b0abdc2df4"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.5.0/device-slot_v0.5.0_darwin_amd64.tar.gz"
      sha256 "a99b4641713049f1e15d68d2436202a800b24897c1c874172e8d42d871d029de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v0.5.0/device-slot_v0.5.0_linux_arm64.tar.gz"
      sha256 "070f917c32e65265049ab0c80645e05ed322b80dc73d8feade838cd3dc0719fe"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v0.5.0/device-slot_v0.5.0_linux_amd64.tar.gz"
      sha256 "0a7f5c4a3dcf78676ac834c59d4757dccb5b2e3be476851ed590fcdd8cc562eb"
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
