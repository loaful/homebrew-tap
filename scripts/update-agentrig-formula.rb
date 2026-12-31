# frozen_string_literal: true

module AgentrigFormula
  REPOSITORY = "loaful/agentrig"
  TARGETS = %w[darwin_arm64 darwin_amd64 linux_arm64 linux_amd64].freeze

  # Only stable releases reach users; .github/workflows/update-agentrig.yml applies the same rule before downloading.
  STABLE_TAG = /\Av((?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*))\z/

  module_function

  def render(tag, checksum_text)
    match = tag.is_a?(String) ? tag.match(STABLE_TAG) : nil
    raise ArgumentError, "invalid release tag: #{tag}" unless match

    version = match[1]
    checksums = parse_checksums(checksum_text)
    assets = TARGETS.to_h do |target|
      filename = "agentrig_#{version}_#{target}.tar.gz"
      checksum = checksums.fetch(filename) { raise ArgumentError, "missing checksum for #{filename}" }
      [target, { filename: filename, checksum: checksum }]
    end

    <<~RUBY
      class Agentrig < Formula
        desc "Manage skills, MCP servers, hooks, and prompts across coding agents"
        homepage "https://github.com/#{REPOSITORY}"
        version "#{version}"

        on_macos do
          on_arm do
            url "#{asset_url(tag, assets.fetch("darwin_arm64")[:filename])}"
            sha256 "#{assets.fetch("darwin_arm64")[:checksum]}"
          end

          on_intel do
            url "#{asset_url(tag, assets.fetch("darwin_amd64")[:filename])}"
            sha256 "#{assets.fetch("darwin_amd64")[:checksum]}"
          end
        end

        on_linux do
          on_arm do
            url "#{asset_url(tag, assets.fetch("linux_arm64")[:filename])}"
            sha256 "#{assets.fetch("linux_arm64")[:checksum]}"
          end

          on_intel do
            url "#{asset_url(tag, assets.fetch("linux_amd64")[:filename])}"
            sha256 "#{assets.fetch("linux_amd64")[:checksum]}"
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
          assert_match version.to_s, shell_output("\#{bin}/rig version --pretty")
          assert_match "resolve", shell_output("\#{bin}/rig skill list --text")
        end
      end
    RUBY
  end

  def parse_checksums(checksum_text)
    checksums = {}
    checksum_text.each_line do |line|
      checksum, filename, extra = line.split
      unless checksum&.match?(/\A[0-9a-f]{64}\z/) && filename && extra.nil?
        raise ArgumentError, "malformed checksum line: #{line.inspect}"
      end
      raise ArgumentError, "duplicate checksum for #{filename}" if checksums.key?(filename)

      checksums[filename] = checksum
    end
    checksums
  end

  def asset_url(tag, filename)
    "https://github.com/#{REPOSITORY}/releases/download/#{tag}/#{filename}"
  end
end

if $PROGRAM_NAME == __FILE__
  unless ARGV.length == 3
    warn "usage: #{$PROGRAM_NAME} <tag> <SHA256SUMS> <formula.rb>"
    exit 2
  end

  tag, checksum_path, formula_path = ARGV
  contents = AgentrigFormula.render(tag, File.read(checksum_path))
  temporary_path = "#{formula_path}.tmp.#{Process.pid}"
  begin
    File.write(temporary_path, contents)
    File.rename(temporary_path, formula_path)
  rescue StandardError
    File.delete(temporary_path) if File.exist?(temporary_path)
    raise
  end
end
