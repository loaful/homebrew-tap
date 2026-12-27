class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.11.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.11.0/corex_1.11.0_darwin_arm64.tar.gz"
      sha256 "3c9a02401169300529d138981a90157baf72d74f7a182829cb09664b1e048ca3"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.11.0/corex_1.11.0_darwin_amd64.tar.gz"
      sha256 "4c79cf53dc3f2a33ec683d2e6820fa987df2ef522e4e953a24477c44a63f1562"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.11.0/corex_1.11.0_linux_arm64.tar.gz"
      sha256 "c4ddd18c3d3aa5179fc10bbce420db7eefbcd60bc99c4bfb8708470fbeff0a79"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.11.0/corex_1.11.0_linux_amd64.tar.gz"
      sha256 "3ffb41d9d21f4ce0c4807ccfcc71a832fea13e18fbc748ae1b7920f296bd9345"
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
