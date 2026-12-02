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
      sha256 "d8748d0cc56c578611d849d73d9b5c466719e3b243639b4a0f1a7948b7b1d0f7"
    else
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-darwin-amd64.tar.gz"
      sha256 "cd641664a563138c73f26a0f61a5e495bf32591456239c5035d2c4a3c84b81fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-linux-arm64.tar.gz"
      sha256 "ad5dd565c9b74136abae53b5ec0c31e1de979f6715f528d82ce9e55737b89447"
    else
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.5/git-scrub-1.0.5-linux-amd64.tar.gz"
      sha256 "cc9fd25d1433b5ecbd115dda02f3b8b3a92a61838c2184e541149d4bf30f076b"
    end
  end

  def install
    bin.install "git-scrub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-scrub --version")
  end
end
