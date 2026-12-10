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
  version "1.0.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.6/git-scrub-1.0.6-darwin-arm64.tar.gz"
      sha256 "9c0958c9d53ccb7f6a4a70b4876709e7bd1d77e32cdec83465949903c367810f"
    else
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.6/git-scrub-1.0.6-darwin-amd64.tar.gz"
      sha256 "291f68360c22fcbba3a38783828ccdb23e49390aca1bbad4f3e1af55adef0993"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.6/git-scrub-1.0.6-linux-arm64.tar.gz"
      sha256 "816eccaf1489a204eb90a566a55575a7a98b26ba34760f921339b2eacbfc55bc"
    else
      url "https://github.com/hyperi-io/git-scrub/releases/download/v1.0.6/git-scrub-1.0.6-linux-amd64.tar.gz"
      sha256 "afe4e8e152b31472b5dc3a02d1b4182c67209c4dd8f7cc88fb255e9efbd93e18"
    end
  end

  def install
    bin.install "git-scrub"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/git-scrub --version")
  end
end
