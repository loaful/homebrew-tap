class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.15.1"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.15.1/corex_1.15.1_darwin_arm64.tar.gz"
      sha256 "a1ac9c7f7568c5550cfea8545249566b3b29a640abbb815107577360967da5f1"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.15.1/corex_1.15.1_darwin_amd64.tar.gz"
      sha256 "a52baa61a373be94ab0c9157734a4628fa298ae3ae93a32cde9f7f0637abc961"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.15.1/corex_1.15.1_linux_arm64.tar.gz"
      sha256 "6eb73be3b616c1b63af15af634583aaaea052d7136e5226b29f9d13d54a835c7"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.15.1/corex_1.15.1_linux_amd64.tar.gz"
      sha256 "20b7c46df06fd67f18faeaadc7d34c7f5da7a9eb7bb61dc5f5dcd025f1f2217e"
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
