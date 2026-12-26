# frozen_string_literal: true

module CorexFormula
  REPOSITORY = "loaful/corex"
  TARGETS = %w[darwin_arm64 darwin_amd64 linux_arm64 linux_amd64].freeze

  # Only stable releases reach users; .github/workflows/update-corex.yml applies the same rule before downloading.
  STABLE_TAG = /\Av((?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*))\z/

  module_function

  def render(tag, checksum_text)
    match = tag.match(STABLE_TAG)
    raise ArgumentError, "invalid release tag: #{tag}" unless match

    version = match[1]
    checksums = parse_checksums(checksum_text)
    assets = TARGETS.to_h do |target|
      filename = "corex_#{version}_#{target}.tar.gz"
      checksum = checksums.fetch(filename) { raise ArgumentError, "missing checksum for #{filename}" }
      [target, { filename: filename, checksum: checksum }]
    end

    <<~RUBY
      class Corex < Formula
        desc "Coding agents in Rex terminals message each other over AMQ"
        homepage "https://github.com/#{REPOSITORY}"
        version "#{version}"
        license "MIT"

        depends_on "avivsinai/tap/amq"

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
          bin.install "corex"
        end

        def caveats
          <<~EOS
            Install the skill and hooks for every agent found (Claude Code, Codex,
            Antigravity, Pi):
              corex install setup

            Start Codex with --no-daemon so its hooks and tools inherit the Rex pane environment.
            Codex runs new hooks only after you approve them with /hooks.
            Upgrades keep the hooks current: they run \#{opt_bin}/corex.
            If `corex install status` reports anything outdated (such as the
            SKILL.md stubs or Pi extension), run `corex install setup` again.
          EOS
        end

        test do
          assert_match "v\#{version}", shell_output("\#{bin}/corex version --text")
          assert_match "mail", shell_output("\#{bin}/corex skill list --text")
        end
      end
    RUBY
  end

  def parse_checksums(checksum_text)
    checksum_text.each_line.to_h do |line|
      checksum, filename = line.split
      unless checksum&.match?(/\A[0-9a-f]{64}\z/) && filename
        raise ArgumentError, "malformed checksum line: #{line.inspect}"
      end

      [filename, checksum]
    end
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
  contents = CorexFormula.render(tag, File.read(checksum_path))
  temporary_path = "#{formula_path}.tmp"
  File.write(temporary_path, contents)
  File.rename(temporary_path, formula_path)
end
