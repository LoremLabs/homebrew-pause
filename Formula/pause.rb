class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3fd03abfa2d4cc4594b088cfc7e654c5a7be332e0a0b47f98c33beef336bc03a"
    sha256 cellar: :any_skip_relocation, big_sur:       "3a2cd1c1e3da217c28f8ebdcebc2dc24872845672134bcd1db7828aebf6bd779"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "fdd60a59e54d974702e0cac8707f2c59b51f795beb14b99d7b8e4697ac19348e"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "72463e0019ec2fbe74cff11ab63a60bfa79bd27ccdb26b5fd34cb6fc67a9f790"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.3/pause_0.1.3_darwin_arm64.tar.gz"
      sha256 "df65428d8e1569bb14ad4e290161cc9530c01f9af0c85b910f26b7c5ed7e4ddb"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.3/pause_0.1.3_darwin_amd64.tar.gz"
      sha256 "aee1be03d3b131f4edcb611a3a7da2e1ac323533e975ed30bbeb7b1f10d3d668"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.3/pause_0.1.3_linux_arm64.tar.gz"
      sha256 "d43430917b87c444ffb1ad1891ccdd4aafc9b3dcd91c7c9b9aababd5047685d9"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.3/pause_0.1.3_linux_amd64.tar.gz"
      sha256 "ab067e4fe6d6371bf29931c8662ea7e827837ce79825c0e096a9dec4b436f5ad"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
