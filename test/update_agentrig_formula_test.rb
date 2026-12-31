# frozen_string_literal: true

require "minitest/autorun"
require "open3"
require "rbconfig"
require "tmpdir"
require_relative "../scripts/update-agentrig-formula"

class UpdateAgentrigFormulaTest < Minitest::Test
  FORMULA_PATH = File.expand_path("../Formula/agentrig.rb", __dir__)
  SCRIPT_PATH = File.expand_path("../scripts/update-agentrig-formula.rb", __dir__)

  CHECKSUMS = <<~TEXT
    #{"a" * 64}  agentrig_1.0.0_darwin_arm64.tar.gz
    #{"b" * 64}  agentrig_1.0.0_darwin_amd64.tar.gz
    #{"c" * 64}  agentrig_1.0.0_linux_arm64.tar.gz
    #{"d" * 64}  agentrig_1.0.0_linux_amd64.tar.gz
  TEXT

  def test_renders_all_supported_archives
    formula = AgentrigFormula.render("v1.0.0", CHECKSUMS)
    base = "https://github.com/loaful/agentrig/releases/download/v1.0.0"

    assert_includes formula, "class Agentrig < Formula"
    assert_includes formula, 'homepage "https://github.com/loaful/agentrig"'
    assert_includes formula, 'version "1.0.0"'
    assert_includes formula, 'bin.install "rig"'
    assert_includes formula, <<~RUBY.gsub(/^(?=.)/, "  ")
      on_macos do
        on_arm do
          url "#{base}/agentrig_1.0.0_darwin_arm64.tar.gz"
          sha256 "#{"a" * 64}"
        end

        on_intel do
          url "#{base}/agentrig_1.0.0_darwin_amd64.tar.gz"
          sha256 "#{"b" * 64}"
        end
      end

      on_linux do
        on_arm do
          url "#{base}/agentrig_1.0.0_linux_arm64.tar.gz"
          sha256 "#{"c" * 64}"
        end

        on_intel do
          url "#{base}/agentrig_1.0.0_linux_amd64.tar.gz"
          sha256 "#{"d" * 64}"
        end
      end
    RUBY
  end

  def test_renders_caveats_and_keeps_formula_interpolation_literal
    formula = AgentrigFormula.render("v1.0.0", CHECKSUMS)

    assert_includes formula, "rig init"
    assert_includes formula, "rig skill install"
    assert_includes formula, 'assert_match version.to_s, shell_output("#{bin}/rig version --pretty")'
    assert_includes formula, 'assert_match "resolve", shell_output("#{bin}/rig skill list --text")'
  end

  def test_round_trips_rendered_formula
    rendered = AgentrigFormula.render("v1.0.0", CHECKSUMS)

    assert_reproduces_formula(rendered)
  end

  # Once Formula/agentrig.rb is committed by the release workflow, rendering its
  # version and checksums must reproduce it byte for byte.
  def test_reproduces_committed_formula
    skip "Formula/agentrig.rb is created on the first stable release" unless File.exist?(FORMULA_PATH)

    assert_reproduces_formula(File.read(FORMULA_PATH))
  end

  def test_ignores_unrelated_checksum_lines
    extra = <<~TEXT
      #{"e" * 64}  agentrig_1.0.0_windows_amd64.zip
      #{"f" * 64}  agentrig_1.0.0_windows_arm64.zip
    TEXT
    formula = AgentrigFormula.render("v1.0.0", CHECKSUMS + extra)

    refute_includes formula, "windows"
  end

  def test_rejects_missing_archive_checksum
    error = assert_raises(ArgumentError) do
      AgentrigFormula.render("v1.0.0", CHECKSUMS.lines.first)
    end

    assert_includes error.message, "missing checksum"
  end

  def test_rejects_malformed_checksum_line
    [
      "not-a-checksum agentrig_1.0.0_darwin_arm64.tar.gz\n",
      "#{"A" * 64}  agentrig_1.0.0_darwin_arm64.tar.gz\n",
      "#{"a" * 64}\n",
      "#{"a" * 64}  agentrig_1.0.0_darwin_arm64.tar.gz extra\n"
    ].each do |bad_line|
      error = assert_raises(ArgumentError, bad_line.inspect) do
        AgentrigFormula.render("v1.0.0", "#{CHECKSUMS}#{bad_line}")
      end

      assert_includes error.message, "malformed checksum line", bad_line.inspect
    end
  end

  def test_rejects_duplicate_checksum_entries
    duplicate = "#{"f" * 64}  agentrig_1.0.0_darwin_arm64.tar.gz\n"
    error = assert_raises(ArgumentError) do
      AgentrigFormula.render("v1.0.0", CHECKSUMS + duplicate)
    end

    assert_includes error.message, "duplicate checksum"
  end

  def test_accepts_stable_release_tags
    %w[v0.1.0 v1.0.0 v1.10.0 v10.20.30].each do |tag|
      version = tag.delete_prefix("v")
      formula = AgentrigFormula.render(tag, CHECKSUMS.gsub("1.0.0", version))

      assert_includes formula, %(version "#{version}")
    end
  end

  # The checksums match each tag's version, so only the tag check can reject it.
  def test_rejects_tags_that_are_not_stable_releases
    %w[
      latest 1.0.0 v1.0 v1.0.0.1
      v1.0.0-rc.1 v1.0.0-fix v1.0.0+b v1.0.0-rc.1+b
      v01.0.0 v1.05.0 v1.0.00
    ].push("v1.0.0\n").each do |tag|
      checksums = CHECKSUMS.gsub("1.0.0", tag.strip.delete_prefix("v"))
      error = assert_raises(ArgumentError, tag.inspect) { AgentrigFormula.render(tag, checksums) }

      assert_includes error.message, "invalid release tag", tag.inspect
    end
  end

  def test_cli_writes_formula_and_rejects_bad_arguments
    Dir.mktmpdir do |dir|
      sums_path = File.join(dir, "SHA256SUMS")
      formula_path = File.join(dir, "agentrig.rb")
      File.write(sums_path, CHECKSUMS)

      stdout, stderr, status = Open3.capture3(RbConfig.ruby, SCRIPT_PATH, "v1.0.0", sums_path, formula_path)
      assert status.success?, "stdout=#{stdout.inspect} stderr=#{stderr.inspect}"
      assert_equal AgentrigFormula.render("v1.0.0", CHECKSUMS), File.read(formula_path)
      assert_equal %w[SHA256SUMS agentrig.rb], Dir.children(dir).sort

      _stdout, stderr, status = Open3.capture3(RbConfig.ruby, SCRIPT_PATH, "v1.0.0")
      assert_equal 2, status.exitstatus
      assert_includes stderr, "usage:"
    end
  end

  def test_cli_preserves_existing_formula_and_cleans_temp_file_on_failure
    Dir.mktmpdir do |dir|
      sums_path = File.join(dir, "SHA256SUMS")
      formula_path = File.join(dir, "agentrig.rb")
      File.write(sums_path, CHECKSUMS)
      File.write(formula_path, "existing formula\n")

      _stdout, _stderr, status = Open3.capture3(RbConfig.ruby, SCRIPT_PATH, "v1.0.0-rc.1", sums_path, formula_path)
      refute status.success?
      assert_equal "existing formula\n", File.read(formula_path)
      assert_equal %w[SHA256SUMS agentrig.rb], Dir.children(dir).sort

      blocking_dir = File.join(dir, "occupied.rb")
      Dir.mkdir(blocking_dir)
      _stdout, _stderr, status = Open3.capture3(RbConfig.ruby, SCRIPT_PATH, "v1.0.0", sums_path, blocking_dir)
      refute status.success?
      assert_equal %w[SHA256SUMS agentrig.rb occupied.rb], Dir.children(dir).sort
    end
  end

  private

  def assert_reproduces_formula(formula_text)
    version = formula_text[/^  version "([^"]+)"$/, 1]
    asset_pattern = %r{url "https://github\.com/loaful/agentrig/releases/download/v[^/]+/([^"]+)"\n\s+sha256 "(\h{64})"}
    pairs = formula_text.scan(asset_pattern)
    checksum_text = pairs.map { |filename, checksum| "#{checksum}  #{filename}\n" }.join

    refute_nil version
    assert_equal AgentrigFormula::TARGETS.length, pairs.length
    assert_equal formula_text, AgentrigFormula.render("v#{version}", checksum_text)
  end
end
