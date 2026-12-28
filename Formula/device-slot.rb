class DeviceSlot < Formula
  desc "Leased Android/iOS device pool and encrypted remote debug bridge for coding agents"
  homepage "https://github.com/loaful/device-slot"
  version "3.0.2"

  on_macos do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.2/device-slot_v3.0.2_darwin_arm64.tar.gz"
      sha256 "4fe164b3952bdd18237478d6632d944a8dc7574381575933cb36f8f4da84265f"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.2/device-slot_v3.0.2_darwin_amd64.tar.gz"
      sha256 "70914850a148d0b9e87f57d23a78b9bc223734d3f8cebc38c088c97b687b02d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.2/device-slot_v3.0.2_linux_arm64.tar.gz"
      sha256 "feb1c9c0c343cde50d085395d3d9596ca1eb0f588d334d8f4246b2ce2a84e937"
    end

    on_intel do
      url "https://github.com/loaful/device-slot/releases/download/v3.0.2/device-slot_v3.0.2_linux_amd64.tar.gz"
      sha256 "535f37e3fb8a5846dfce12ed6ac99c7b2afd92b459da92c5f11029b0352bb775"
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
