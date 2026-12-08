class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "69e11018192f0693b9c50ced3072b6f3f75c268c07a2a81d9c64bdb339c812ae"
    sha256 cellar: :any_skip_relocation, big_sur:       "c31fab34daafad37a54d259967c7f52f4923cf0069bc62d6b2248283bf10bdf5"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "8775623190dfd844aaefee80d471449b7ff52b4e0657513d0679affb24d40bce"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8a06be38fbd3e610efdf666e299c6a7ad53b8cd663c37fb52d417be6394719a9"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.1/pause_0.1.1_darwin_arm64.tar.gz"
      sha256 "e5bcdc06a97cd5a4456e078f8556c602e28922fde47a65517ddca03b6d68c6f4"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.1/pause_0.1.1_darwin_amd64.tar.gz"
      sha256 "47dc909c94509cf8002c740b1573b4ed7fabfffb0241aa8b6a0593e7f410731e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.1/pause_0.1.1_linux_arm64.tar.gz"
      sha256 "474be22e4f886b41fb971aef6b430e49bef65694a938f39f31731789e6e8e252"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.1/pause_0.1.1_linux_amd64.tar.gz"
      sha256 "120970cc20e4605e4bc1ce3544ce6948f095a5c7ea1e106045c27f8692baebe1"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
