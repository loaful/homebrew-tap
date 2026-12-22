class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.6.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.0/corex_1.6.0_darwin_arm64.tar.gz"
      sha256 "15b1447f86e6f38a949f113efcb9d7aecffc5af18409343f5d990d15d7c50e63"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.0/corex_1.6.0_darwin_amd64.tar.gz"
      sha256 "337f2a3f71a4d08583635e28b550a68f1f2890818d102befeaaed4b0f92b2e59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.0/corex_1.6.0_linux_arm64.tar.gz"
      sha256 "8ea63c58fb13daca62ed55681a84ab4e7627ff73e6aebd488bfbce55b4c26b28"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.0/corex_1.6.0_linux_amd64.tar.gz"
      sha256 "5d6a236a063d44ee7cf48564a45570800ed41ba6d6dd8c2ad68723b645f54f9c"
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
