# Project:   git-scrub
# File:      packaging/homebrew/git-scrub.rb
# Purpose:   Homebrew formula template for git-scrub, rendered into
#            hyperi-io/homebrew-tap Formula/git-scrub.rb by each release
# Language:  Ruby
#
# License:   Apache-2.0
# Copyright: (c) 2026 HYPERI PTY LIMITED

class GitScrub < Formula
  desc "Surgical removal of unwanted content from git history"
  homepage "https://github.com/hyperi-io/git-scrub"
  version "1.0.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-darwin-arm64.tar.gz"
      sha256 "1a43f80a4332306bac164b0520040e281163d6bd44256537067e9cd0376ff812"
    else
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-darwin-amd64.tar.gz"
      sha256 "ee5f33904fe54ff0b45c68a362cf936cc5f8cb942e49f7c97f5be54b66f6d2bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-linux-arm64.tar.gz"
      sha256 "64472e5e382e0f87656d14a61e0cda69de4c904bd93e173bee544f247e2d7332"
    else
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-linux-amd64.tar.gz"
      sha256 "ba71d6e341372639585d3f97f79a5ba13fdd9e03033465ab9c21a78db16dda72"
    end
  end

  def install
    bin.install "git-scrub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-scrub --version")
  end
end
