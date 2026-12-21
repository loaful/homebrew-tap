class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "2.0.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.0/device-slot_v2.0.0_darwin_arm64.tar.gz"
      sha256 "1b90d08a19ec4f78b97415e8b97391c32ec2a5492853a55c4799fe723b6bccc7"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.0/device-slot_v2.0.0_darwin_amd64.tar.gz"
      sha256 "3c02a3104914469029c906aba09edfa2a105653b47218185d391a05164afd4b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.0/device-slot_v2.0.0_linux_arm64.tar.gz"
      sha256 "9db666b4d0b027450cacaca596a208ff704156c368dba9620a9997aaf8b8145f"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v2.0.0/device-slot_v2.0.0_linux_amd64.tar.gz"
      sha256 "5221ffb7ad04df65ac5892e65e8aea40a2fbe375366ee52f37d10c34771934e8"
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
