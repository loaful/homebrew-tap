class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.6.2"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.2/corex_1.6.2_darwin_arm64.tar.gz"
      sha256 "51558b703415a213f598f71bd09c76d14f8102b5c45d96a0f3146c1a7397ed81"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.2/corex_1.6.2_darwin_amd64.tar.gz"
      sha256 "24d58c9ce0edc07bcc42236dcd92b6d0a7bd20b0d3cbc350ec5d37bb906afb57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.2/corex_1.6.2_linux_arm64.tar.gz"
      sha256 "af7a8243b8c7bc0969be42cc5773be84136a45318cca7d61fc35cd88c087ef48"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.2/corex_1.6.2_linux_amd64.tar.gz"
      sha256 "fb224660a04fb7c596551a1b85a4c90b2a2bcc7f8d83bc564591f82565e4089c"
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
