# typed: false
# frozen_string_literal: true

# Homebrew formula for aiquokka — updated by this tap's sync workflow.
class Aiquokka < Formula
  desc "Unified subscription quota monitor for Claude, Codex, Cursor, Grok, and more"
  homepage "https://github.com/iugamlabs/aiquokka"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/iugamlabs/aiquokka/releases/download/v0.4.0/aiquokka-macos-arm64"
      sha256 "dc4e2fd2168fb0e453ef585799865336a3e52b5dd9a398ba43364ad3663d3516"

      def install
        bin.install "aiquokka-macos-arm64" => "aiquokka"
      end
    end

    on_intel do
      url "https://github.com/iugamlabs/aiquokka/releases/download/v0.4.0/aiquokka-macos-amd64"
      sha256 "7ce5505ebe48a14f569a78c7e56ba01cd59b79c42fed8b584592ef0809479363"

      def install
        bin.install "aiquokka-macos-amd64" => "aiquokka"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iugamlabs/aiquokka/releases/download/v0.4.0/aiquokka-linux-arm64"
      sha256 "25ece4214ad8c0e5624f2d9ed713d4e4f545aaea970e788f82911b3ee54f9152"

      def install
        bin.install "aiquokka-linux-arm64" => "aiquokka"
      end
    end

    on_intel do
      url "https://github.com/iugamlabs/aiquokka/releases/download/v0.4.0/aiquokka-linux-amd64"
      sha256 "74daf4c694de53c8eb9524094d6450d3cc143bbe90a155600fa199ca33f1ac89"

      def install
        bin.install "aiquokka-linux-amd64" => "aiquokka"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aiquokka --version")
  end
end
