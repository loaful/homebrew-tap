class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.0.3"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.3/device-slot_v3.0.3_darwin_arm64.tar.gz"
      sha256 "9fa5237d28d82693b217bfeb7e56984c777adedb7e0fba1c84e1e4c8c84d85cc"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.3/device-slot_v3.0.3_darwin_amd64.tar.gz"
      sha256 "21a46588a5276b55fea95a046b13db0022b8619c320ca4c08e7e75cc910b3f0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.3/device-slot_v3.0.3_linux_arm64.tar.gz"
      sha256 "ba672844671e5babb04fd71cfb2b0dcbc9cd1c6e9e609f2477525f1f4588d0f0"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.3/device-slot_v3.0.3_linux_amd64.tar.gz"
      sha256 "792f86b06c8ce2fcf7ebff64fc14ed3c2f12428cfb6e578ead4b50bcf9cf1332"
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
