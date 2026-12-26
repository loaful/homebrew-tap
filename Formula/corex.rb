class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.8.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.8.0/corex_1.8.0_darwin_arm64.tar.gz"
      sha256 "1eb6242d0c7bfb85133f69ac489b3216e199232e6b3711f1df753e0e3cfb234b"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.8.0/corex_1.8.0_darwin_amd64.tar.gz"
      sha256 "b5f4dc1b579e19ea14130595f179238aecbc8c65a10a5fd0dec425734c1917a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.8.0/corex_1.8.0_linux_arm64.tar.gz"
      sha256 "232c6cbfb270ccb6c844390daf2004912442a57df359f1266aa0b41223234499"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.8.0/corex_1.8.0_linux_amd64.tar.gz"
      sha256 "bb99584548fcf5ab11d624ba72a0bcc8e67b484f76b6342039cec93b3e56eb2a"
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
