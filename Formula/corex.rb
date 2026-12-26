class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.7.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.7.0/corex_1.7.0_darwin_arm64.tar.gz"
      sha256 "2eca181b93683f3219d2e26f4a03448866436a0220be73d16fa78a78351c546d"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.7.0/corex_1.7.0_darwin_amd64.tar.gz"
      sha256 "862942f021a4be1e791aa31614ba05533abf6403e3e25042f163f0901355e5d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.7.0/corex_1.7.0_linux_arm64.tar.gz"
      sha256 "0bddde55acf1064ac0c0dcebd8c740620de2be80c72a70d501834ef70971dc09"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.7.0/corex_1.7.0_linux_amd64.tar.gz"
      sha256 "b4890b6c2dea91344f4fd378e6fe85d192364d2a0dd0019192e05ceaf266b7ca"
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
