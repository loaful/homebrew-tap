class Agentrig < Formula
  desc "Manage skills, MCP servers, hooks, and prompts across coding agents"
  homepage "https://github.com/loaful/agentrig"
  version "1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/loaful/agentrig/releases/download/v1.0.0/agentrig_1.0.0_darwin_arm64.tar.gz"
      sha256 "3e5d127d3aa044e3d44ff00dd8a99190ea3b83cae790b7b56b286b71f16dc8c5"
    end

    on_intel do
      url "https://github.com/loaful/agentrig/releases/download/v1.0.0/agentrig_1.0.0_darwin_amd64.tar.gz"
      sha256 "75027be663afc9efd501d87138ef3b77eb0f54868c8b830a4e7ef5b5f90d556a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/loaful/agentrig/releases/download/v1.0.0/agentrig_1.0.0_linux_arm64.tar.gz"
      sha256 "fdda2a0fbb94416cb08d48e4130c29e5d95956de0d3cb849ede985271a6641c8"
    end

    on_intel do
      url "https://github.com/loaful/agentrig/releases/download/v1.0.0/agentrig_1.0.0_linux_amd64.tar.gz"
      sha256 "d1226800de88643c6778d04985038c8891be6396c5a9785aa56bd68019991162"
    end
  end

  def install
    bin.install "rig"
  end

  def caveats
    <<~EOS
      Bootstrap the resource catalog (~/.agents/resources):
        rig init

      Install the embedded operator skill (supports --dry-run and --dir <path>):
        rig skill install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rig version --pretty")
    assert_match "resolve", shell_output("#{bin}/rig skill list --text")
  end
end
