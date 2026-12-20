class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.4.1"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.4.1/corex_1.4.1_darwin_arm64.tar.gz"
      sha256 "347bfdd5c3954e0dfcb692f3596e97d3b9db5ce6113628391669926b100ccb5d"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.4.1/corex_1.4.1_darwin_amd64.tar.gz"
      sha256 "92121820eaadc8284e79eb6d9dfc3169f3c19a693b00a4f0218ca68f3ee8021c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.4.1/corex_1.4.1_linux_arm64.tar.gz"
      sha256 "a71e1282f0fd68aafeb05c861f2b0f464648f0558ef137c9b7ee50162b0fc52c"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.4.1/corex_1.4.1_linux_amd64.tar.gz"
      sha256 "ccdbebc30b35950f67b1767f8e640ca321b2b36f1c9efd679f42b3a6576c4ec3"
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
