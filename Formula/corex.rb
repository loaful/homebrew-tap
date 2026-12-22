class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.6.1"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.1/corex_1.6.1_darwin_arm64.tar.gz"
      sha256 "6c6b6551dafff7a8ed483202041fb32667963bfef20e1d0c02d1ba839dd6294f"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.1/corex_1.6.1_darwin_amd64.tar.gz"
      sha256 "06d05a48c1c4c6fceb778d1d1e84e3c15b8dfca7205e3c14f45f151a5dac72e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.1/corex_1.6.1_linux_arm64.tar.gz"
      sha256 "603d09f825e124a428bb9124894a7482f6c3a0187d04bc8040ad4ca362438a64"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.1/corex_1.6.1_linux_amd64.tar.gz"
      sha256 "6fc2d7bf3b86a32338e2e667074ed933b8304e3276cdfad30251bc631b67077e"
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
