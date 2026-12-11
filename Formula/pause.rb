class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.14"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d8009563bd7088ce9bfae5418070f30b783cfd7358f7d4f9d1936d21fd1f72a9"
    sha256 cellar: :any_skip_relocation, big_sur:       "062813019c325e7cb59a45fcff297dcb6e35a0f7359fd77130b5a53f20e78329"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "ef9441c0396461f0b326ea073c65596ec4843796e4df2bc5ca2a4b0dd58a47f9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "16b5eda5d8689c071ebc930946b0b486c0c2b8bd6a44b01bd9e3b8c0da0d43e5"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.14/pause_0.1.14_darwin_arm64.tar.gz"
      sha256 "227a079062969f407f193b07cf87f55c05feda4d0900806db0ef0812f84626e8"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.14/pause_0.1.14_darwin_amd64.tar.gz"
      sha256 "711855e4945065e02475363582ea483e1c141f43b1099ba728001eca641d80cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.14/pause_0.1.14_linux_arm64.tar.gz"
      sha256 "32f66fd79d1304dbad405fa95772531dce7c70fec749af55e903049f21b1685c"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.14/pause_0.1.14_linux_amd64.tar.gz"
      sha256 "63beacfab55f219a0389a1567ab7d067d3b2e4bdb79d86429a8359207cffe9dd"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
