class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pause/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0fc73dacaca0408d15aedd8844dec1616b9185c593af210338c2d2855ef62ccd"
    sha256 cellar: :any_skip_relocation, big_sur:       "77216ba531a3924acf795258dcc17d15c624330ae80635cf00e435f823b3be28"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "6634ff647ac497057bcf1426441698e5bff59ca582301e7103db9c3e369b8e41"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "a6d72e6ebcb9a28d716bcfee7b57716be6c84fe9aa32a6c8cdda5574c2f47b74"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pause/releases/download/v0.1.0/pause_0.1.0_darwin_arm64.tar.gz"
      sha256 "6faccb1929c17834af3127086c98da3faacb9f4c784fe0861e4f7a4e959c82ca"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pause/releases/download/v0.1.0/pause_0.1.0_darwin_amd64.tar.gz"
      sha256 "04f58a37a788b1c40f258006e287a6846aa5a41c217eb40bd2c61856f5e82ca7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pause/releases/download/v0.1.0/pause_0.1.0_linux_arm64.tar.gz"
      sha256 "038eddb36db9626a8b67ae10792c539b75c840d2ecdd8fc49e17d4fe6c079371"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pause/releases/download/v0.1.0/pause_0.1.0_linux_amd64.tar.gz"
      sha256 "ae39909f8f1814b2aef821fa96dc1663f3dace3627114730aab1ed1fa34d66c1"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
