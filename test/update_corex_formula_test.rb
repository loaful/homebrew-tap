# frozen_string_literal: true

require "minitest/autorun"
require_relative "../scripts/update-corex-formula"

class UpdateCorexFormulaTest < Minitest::Test
  FORMULA_PATH = File.expand_path("../Formula/corex.rb", __dir__)

  CHECKSUMS = <<~TEXT
    #{"a" * 64}  corex_1.5.0_darwin_arm64.tar.gz
    #{"b" * 64}  corex_1.5.0_darwin_amd64.tar.gz
    #{"c" * 64}  corex_1.5.0_linux_arm64.tar.gz
    #{"d" * 64}  corex_1.5.0_linux_amd64.tar.gz
  TEXT

  def test_renders_all_supported_archives
    formula = CorexFormula.render("v1.5.0", CHECKSUMS)
    base = "https://github.com/loaful/corex/releases/download/v1.5.0"

    assert_includes formula, 'version "1.5.0"'
    assert_includes formula, <<~RUBY.gsub(/^(?=.)/, "  ")
      on_macos do
        on_arm do
          url "#{base}/corex_1.5.0_darwin_arm64.tar.gz"
          sha256 "#{"a" * 64}"
        end

        on_intel do
          url "#{base}/corex_1.5.0_darwin_amd64.tar.gz"
          sha256 "#{"b" * 64}"
        end
      end

      on_linux do
        on_arm do
          url "#{base}/corex_1.5.0_linux_arm64.tar.gz"
          sha256 "#{"c" * 64}"
        end

        on_intel do
          url "#{base}/corex_1.5.0_linux_amd64.tar.gz"
          sha256 "#{"d" * 64}"
        end
      end
    RUBY
  end

  def test_keeps_formula_interpolation_literal
    formula = CorexFormula.render("v1.5.0", CHECKSUMS)

    assert_includes formula, 'they run #{opt_bin}/corex.'
    assert_includes formula, 'assert_match "v#{version}", shell_output("#{bin}/corex version --text")'
  end

  # The committed formula is always renderer output, so rendering its own
  # version and checksums must reproduce it byte for byte.
  def test_reproduces_committed_formula
    committed = File.read(FORMULA_PATH)
    version = committed[/^  version "([^"]+)"$/, 1]
    asset_pattern = %r{url "https://github\.com/loaful/corex/releases/download/v[^/]+/([^"]+)"\n\s+sha256 "(\h{64})"}
    pairs = committed.scan(asset_pattern)
    checksum_text = pairs.map { |filename, checksum| "#{checksum}  #{filename}\n" }.join

    refute_nil version
    assert_equal CorexFormula::TARGETS.length, pairs.length
    assert_equal committed, CorexFormula.render("v#{version}", checksum_text)
  end

  def test_ignores_unrelated_checksum_lines
    extra = "#{"e" * 64}  corex_1.5.0_windows_amd64.zip\n"
    formula = CorexFormula.render("v1.5.0", CHECKSUMS + extra)

    refute_includes formula, "windows"
  end

  def test_rejects_missing_archive_checksum
    error = assert_raises(ArgumentError) do
      CorexFormula.render("v1.5.0", CHECKSUMS.lines.first)
    end

    assert_includes error.message, "missing checksum"
  end

  def test_rejects_malformed_checksum_line
    error = assert_raises(ArgumentError) do
      CorexFormula.render("v1.5.0", "#{CHECKSUMS}not-a-checksum corex_1.5.0_darwin_arm64.tar.gz\n")
    end

    assert_includes error.message, "malformed checksum line"
  end

  def test_accepts_stable_release_tags
    %w[v0.37.0 v1.0.0 v1.10.0 v10.20.30].each do |tag|
      version = tag.delete_prefix("v")
      formula = CorexFormula.render(tag, CHECKSUMS.gsub("1.5.0", version))

      assert_includes formula, %(version "#{version}")
    end
  end

  # The checksums match each tag's version, so only the tag check can reject it.
  def test_rejects_tags_that_are_not_stable_releases
    %w[
      latest 1.5.0 v1.5 v1.5.0.1
      v1.5.0-rc.1 v1.5.0-fix v1.5.0+b v1.5.0-rc.1+b
      v01.5.0 v1.05.0 v1.5.00
    ].push("v1.5.0\n").each do |tag|
      checksums = CHECKSUMS.gsub("1.5.0", tag.strip.delete_prefix("v"))
      error = assert_raises(ArgumentError, tag.inspect) { CorexFormula.render(tag, checksums) }

      assert_includes error.message, "invalid release tag", tag.inspect
    end
  end
end
