class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.9.2"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.9.2/corex_1.9.2_darwin_arm64.tar.gz"
      sha256 "577a0ab7404aabd2f4e4bb331573b1916b0138d350bb7e0c03df7e8cc79b5c7c"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.9.2/corex_1.9.2_darwin_amd64.tar.gz"
      sha256 "041ab9b71d4209a98659633dc611777dc77402c6ef69ed91a994a9e57aa150d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.9.2/corex_1.9.2_linux_arm64.tar.gz"
      sha256 "e7eceee02992b0852e459291b2173d02a13bb6e0399a0a2389f383881025d3e0"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.9.2/corex_1.9.2_linux_amd64.tar.gz"
      sha256 "ccf4c43ea8d403bc1bccebce24e03d6cb1bfcd08444407f8b1abc3dfca821cf1"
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
