class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.6.3"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.3/corex_1.6.3_darwin_arm64.tar.gz"
      sha256 "bd815070519ccdb0e6f30d2e7157b4b275277a038b9bcd7b25266305396e9d51"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.3/corex_1.6.3_darwin_amd64.tar.gz"
      sha256 "ddd38175c9588e7d25a3c9fcba94893dc8a24b9425b2c9af4a0a8620dd4874eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.6.3/corex_1.6.3_linux_arm64.tar.gz"
      sha256 "1a5e10ce7463b7c2e052f00ff89de955101e700919ac99c08d840e76eefa07b9"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.6.3/corex_1.6.3_linux_amd64.tar.gz"
      sha256 "327df6fb3afa071d7d30e60b7f11e0591bbd767edf41e7909e372b6859b1cefa"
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
