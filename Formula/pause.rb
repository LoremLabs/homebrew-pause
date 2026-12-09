class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.6"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "346816556e8306314e7138a97c40e647dc0e982574d241b7c3741132a4909497"
    sha256 cellar: :any_skip_relocation, big_sur:       "03c380ef63b142c87e01fc6637be48bc7b7a539f8d8afe2cd82ce9ed02365f83"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "565bbc55b47a5699c768199c6361566541639f167bd876ee77131052d587c785"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e89233f7a52158752885237b64d00d753f087f26a907f4c80cb30d2b182da702"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.6/pause_0.1.6_darwin_arm64.tar.gz"
      sha256 "05f7995744bfe8a9a9d1bbc8ac39e32de734c6651d2e62fae3d694c459cb34da"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.6/pause_0.1.6_darwin_amd64.tar.gz"
      sha256 "22c388476c19c3cd7d43a94d4516154046a1f0ff2003389e8f5d119bcca44e03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.6/pause_0.1.6_linux_arm64.tar.gz"
      sha256 "7ad1371a25dbf8db23795ca2f108dc7b9cbf00af3e6a126b59a28447c3900599"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.6/pause_0.1.6_linux_amd64.tar.gz"
      sha256 "1d1274ae7254c618420d9d050650f4530a8635385c98fa34a47db2164456dc4a"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
