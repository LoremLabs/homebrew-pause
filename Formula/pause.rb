class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.5"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "8055ff2299187cea88ecbb7d898f6a7eb88250e2464a5334e7c42754f8300abf"
    sha256 cellar: :any_skip_relocation, big_sur:       "1f2b3abdfafe72433eeead429e09bf8835dd9caacfad1ee64468e057891e216f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "01f51576bf53697d95d7af012738b4bff3885c510e4aa61229a66b26f45e2b04"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "f8f3dbbf70864b7f0795a2056fe1cfba54a3a063c8afb4cf3340dc779cd7a2fb"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.5/pause_0.1.5_darwin_arm64.tar.gz"
      sha256 "89d51f174192a8f60896f8b319bfd8921eb562d4c26a3397d5677353163883eb"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.5/pause_0.1.5_darwin_amd64.tar.gz"
      sha256 "ab169c6441388243cd4bb9cec1cf429ff74887a62cbf9915a8826c68146297d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.5/pause_0.1.5_linux_arm64.tar.gz"
      sha256 "c50a6b375e922f4f1c3dded1b32c46955a788b3038401fd9b7561c5e67fd330a"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.5/pause_0.1.5_linux_amd64.tar.gz"
      sha256 "bc385b6dbfea42a52a90f497294873bb764c9c76b0e1a17085ad048d423c27fb"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
