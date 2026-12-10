class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.11"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "9316a810c933743b0b7fbd91c4af275382517529af9c74a8bdd60d2541bc10d2"
    sha256 cellar: :any_skip_relocation, big_sur:       "bc6b8855b0016a0eed4e66b65ac530ef47f15cdfef07d0e89f8db7272525c303"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "3f43049c1acc6704754852b7946eedc0ae57c4f596e604ba4821f3cde4559319"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e9a5d09a0a2d9154addc343f27fbad8a1415615b36965c5ffced5c4acc0d8a95"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.11/pause_0.1.11_darwin_arm64.tar.gz"
      sha256 "c1bee1bc2512c333d7621c97828e21c73bc1f984ffa39d6d54537053d593ccb6"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.11/pause_0.1.11_darwin_amd64.tar.gz"
      sha256 "2fb48fd01c959d791aeec9a8328f10a5e2052dab56820ed0fdaccfef51cefb6a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.11/pause_0.1.11_linux_arm64.tar.gz"
      sha256 "8d135258a9a7bf4d1342d811608813ddb8b331496920793004a7a3f454ea0ba0"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.11/pause_0.1.11_linux_amd64.tar.gz"
      sha256 "0dd8f970ca69bf387231a589bf3022cd8e6d9be84cf80d42c47ffad9ecc3110e"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
