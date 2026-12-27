class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.9.1"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.9.1/corex_1.9.1_darwin_arm64.tar.gz"
      sha256 "6b74a807ddb2060d2dac346e1c1c56c31d0a8dd153180133ee2c5a536f3f403b"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.9.1/corex_1.9.1_darwin_amd64.tar.gz"
      sha256 "15e59b216e09e81aa1d030daceb9593406f076e27e79e4c9fe89672b37c3fff4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.9.1/corex_1.9.1_linux_arm64.tar.gz"
      sha256 "5639dd1829dc47ad0ce25d004c37ab1580d15559ec2db82f9345c50c83cdd941"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.9.1/corex_1.9.1_linux_amd64.tar.gz"
      sha256 "edfba83b3db687720bfff3a7446e0c4f37ed314679f8b8eb8ccd463b68ab9369"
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
