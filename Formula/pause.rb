class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.7"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "b308fd6529213330462432300fe7bcdd6d6284eeb81525a32fd45bf958a23009"
    sha256 cellar: :any_skip_relocation, big_sur:       "a98401796856aef3972604e5ff259f98f5ed84b6313a9c17184fc8d0e058f0ef"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "655141ee004150d8fe53499b18953c50a6739678cae116b96dc328daca090778"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0e6de07a69858346d5c6818fb19bc59acc0772bd768aa71c852e1f9cb7d721f2"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.7/pause_0.1.7_darwin_arm64.tar.gz"
      sha256 "980d967dd34b5856bc357b5f2cc7d41e166e224df6234bf935b63bbe6ff585fa"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.7/pause_0.1.7_darwin_amd64.tar.gz"
      sha256 "e760b1f42a5d7b0330157272155719a92cfdbc0621cb93ab47db2586b1a0cf76"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.7/pause_0.1.7_linux_arm64.tar.gz"
      sha256 "067d42c0b40e44eddbbedf19f26c75048904430ddf349549ef109701544e9a35"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.7/pause_0.1.7_linux_amd64.tar.gz"
      sha256 "4927cece1a5ffa4e202332f42ec9c4393bef54fdaff746aa2e8d0ab913814765"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
