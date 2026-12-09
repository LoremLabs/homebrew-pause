class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "11af39caf97e860d9cccd665a5f80851e29f00acc7e38363ac9dd9f03e2e751f"
    sha256 cellar: :any_skip_relocation, big_sur:       "f0668b8ff38c78c2d1da69288c0c46efb15eefdb6d94d15baacdd3fed909246b"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5d636bc8117b86188fe7c3e92b98fd478788a11bba4c1d10ddd00ebb4f78476c"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "dc3b5b034ce6f17ca69601de6ab8c4031a866755e0e533230a52a5609bb779d9"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.4/pause_0.1.4_darwin_arm64.tar.gz"
      sha256 "393d6ccbdac16bd6ecffe7bc5cbafbc74da1a9f050df0a37a88f44c973da464f"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.4/pause_0.1.4_darwin_amd64.tar.gz"
      sha256 "5189c2e31a6bcea22c6eb5f516614f030d0cb54ccf5652f28a8688973534b879"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.4/pause_0.1.4_linux_arm64.tar.gz"
      sha256 "9b9392d7e9c21a097a45f48e9314a5594b6132bbfa809d29b151e6cf7129a3c2"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.4/pause_0.1.4_linux_amd64.tar.gz"
      sha256 "9acbca4256e249750a1690c0ad1c21647cf001818ba6c9bb5fa1276f6722145b"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
