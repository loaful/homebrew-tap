class Corex < Formula
  desc "Coding agents in Rex terminals message each other over AMQ"
  homepage "https://github.com/loaful/corex"
  version "1.13.0"
  license "MIT"

  depends_on "avivsinai/tap/amq"

  on_macos do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.13.0/corex_1.13.0_darwin_arm64.tar.gz"
      sha256 "bfc943921aa982ffa7c42c20e9e075c6ebbaa06c52ce294d1be15fa119ae689a"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.13.0/corex_1.13.0_darwin_amd64.tar.gz"
      sha256 "defc628c98111fdf9b155eee7239e5194208367401acc794f4007d81fbd76be7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/corex/releases/download/v1.13.0/corex_1.13.0_linux_arm64.tar.gz"
      sha256 "ce611e55d1b7d0ef2d4855801a20d3ca3d7235f5422449f236576ab93fb68ee2"
    end

    on_intel do
      url "https://github.com/loaful/corex/releases/download/v1.13.0/corex_1.13.0_linux_amd64.tar.gz"
      sha256 "03926e345583d145157c28ba078ba41f371ca73211b3d141284b8223cdc079c0"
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
