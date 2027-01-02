class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.15.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.15.0/corex_1.15.0_darwin_arm64.tar.gz"
      sha256 "22c459dd815f6d0cbf84193d790a045e292835ff36c086cb5cc9de4151ff7c84"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.15.0/corex_1.15.0_darwin_amd64.tar.gz"
      sha256 "89384631ddd3d83c6ecafd3c603c0cca950e319d6817052eee5c5491bc923c3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.15.0/corex_1.15.0_linux_arm64.tar.gz"
      sha256 "50be48c3c04f620c027d97945b9adaa0bc330b93aa8f137405906c5c3a71630f"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.15.0/corex_1.15.0_linux_amd64.tar.gz"
      sha256 "932992d167830844ada801898b0780cba335b912d344b2e0a80c62ec8a9a756d"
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
