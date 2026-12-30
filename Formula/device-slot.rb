class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.1.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.0/device-slot_v3.1.0_darwin_arm64.tar.gz"
      sha256 "06849e87d2b840093c3703f79346a56e82fee833fdeab44f9d4c55f1b6ce603a"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.0/device-slot_v3.1.0_darwin_amd64.tar.gz"
      sha256 "17e7fa87dc597873b43b8fd8b2da1290be6b890285b3385cf1d0d627cd4184b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.0/device-slot_v3.1.0_linux_arm64.tar.gz"
      sha256 "a33c5197b8e6982d801af2bc2b205da4a19dd4bd826c30d683438f26e748b43b"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.0/device-slot_v3.1.0_linux_amd64.tar.gz"
      sha256 "dd2f56fd666e13169a77a37662f8b9f01c68f938bdcae127295786e78e7e0623"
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
