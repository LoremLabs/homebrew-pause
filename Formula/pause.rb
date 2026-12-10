class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.13"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "6d55fb2c04e2fa0da36b7029e603ffa74ca93900d2fcbc70cc556c3b96af13d9"
    sha256 cellar: :any_skip_relocation, big_sur:       "9946f68137a8babee8aae1a085c881704041af3b2a26297167c8c365cc6047e0"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "90fde393c59f9dda5aba5fd125ff914048075619f09e4be637e42e368c2f2e1d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "84f00acab733dff03163a776b3a614abb377ef18cbcbda7b09160e9abbe68b12"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.13/pause_0.1.13_darwin_arm64.tar.gz"
      sha256 "71a156f0edbb25a41cb3039f2c3a9fa53e6ee559f7535d0e8419949336e234a7"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.13/pause_0.1.13_darwin_amd64.tar.gz"
      sha256 "f70530254f713e21c7e62b0377093475d77642fef3ed43f2e696cd6c2fe0a841"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.13/pause_0.1.13_linux_arm64.tar.gz"
      sha256 "eebd614bde875fcc144c5460da121d13bc913adf3003c22f3d2dc7c13abae86f"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.13/pause_0.1.13_linux_amd64.tar.gz"
      sha256 "16248f1bb862fd210ec97f6bb8340befe98f013e2274525c73aac5db09c87afb"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
