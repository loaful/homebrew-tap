class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.1.3"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.3/device-slot_v3.1.3_darwin_arm64.tar.gz"
      sha256 "829380b542044f06c88a81fb8a55ce720f5d303133e91aa136c9f588afd129a5"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.3/device-slot_v3.1.3_darwin_amd64.tar.gz"
      sha256 "1337710a8642b1bd1fd5990617adcf253185fb1ed9f58a21dbd704c712a37ca5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.3/device-slot_v3.1.3_linux_arm64.tar.gz"
      sha256 "c3c104a4e6a3e6303b47a6180a06b5dcc9646e358b40af8df4e56d30fe2dddac"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.1.3/device-slot_v3.1.3_linux_amd64.tar.gz"
      sha256 "00fbc1dce645251ae36a8f7e57f34a936ee9ef09efa42f4c37155467807874d9"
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
