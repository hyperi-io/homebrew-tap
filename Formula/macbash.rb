# Project:   macbash
# File:      Formula/macbash.rb (rendered)
# Purpose:   Homebrew formula
# Language:  Ruby
#
# License:   Apache-2.0
# Copyright: (c) 2025-2026 HYPERI PTY LIMITED

class Macbash < Formula
  desc "Check bash scripts for macOS compatibility"
  homepage "https://github.com/hyperi-io/macbash"
  version "1.5.13"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://downloads.hyperi.io/macbash/v1.5.13/macbash-darwin-arm64.tar.gz"
      sha256 "822940b49405056186210adbf134c925a2d5982ba1c18fa8010cd6874aa4e582"
    else
      url "https://downloads.hyperi.io/macbash/v1.5.13/macbash-darwin-amd64.tar.gz"
      sha256 "8688d0dc16ebbcc93611f0b14d061f57191fd72537f7d4679218c209d4f20d9f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.hyperi.io/macbash/v1.5.13/macbash-linux-arm64.tar.gz"
      sha256 "5924b564224b8b204ac2b29ccbac2c6e1f4111376def9b2ffa54abb3b06f67d2"
    else
      url "https://downloads.hyperi.io/macbash/v1.5.13/macbash-linux-amd64.tar.gz"
      sha256 "141e4c4c9b7779c487a05143f5d3d8a08f1c2175c36b87c27f3bfa717e0aede0"
    end
  end

  def install
    bin.install "macbash"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/macbash --version")
  end
end
