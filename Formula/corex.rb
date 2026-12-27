class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.10.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.10.0/corex_1.10.0_darwin_arm64.tar.gz"
      sha256 "93555923ca02906c8a80c3438740b5c6437b8f4cb38371aa48e29e753755d1e5"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.10.0/corex_1.10.0_darwin_amd64.tar.gz"
      sha256 "f6b6b27ef5a5053bd39fc88fd4a712eedad73df79331899f7dc37ecac0b42343"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.10.0/corex_1.10.0_linux_arm64.tar.gz"
      sha256 "9269ccc3663ab580c7fc7f130fc62ec06861ef11123ca9bace77e14f4770f1f9"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.10.0/corex_1.10.0_linux_amd64.tar.gz"
      sha256 "247dbf35f9af14807cd64e984f7e707c38b89dc063ffeb8fa6c1e88e1c880aa0"
    end
  end

  def install
    bin.install "corex"
  end

  def caveats
    <<~EOS
      Install the skill and hooks for every agent found (Claude Code, Codex,
      Antigravity, Pi):
        corex install setup

      Start Codex with --no-daemon so its hooks and tools inherit the Rex pane environment.
      Codex runs new hooks only after you approve them with /hooks.
      Upgrades keep the hooks current: they run #{opt_bin}/corex.
      If `corex install status` reports anything outdated (such as the
      SKILL.md stubs or Pi extension), run `corex install setup` again.
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/corex version --text")
    assert_match "mail", shell_output("#{bin}/corex skill list --text")
  end
end
