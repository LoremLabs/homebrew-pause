class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.10"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "fd58e571fbd00b13660ef5a50ee430af88856746e89821598cb3654421741ae7"
    sha256 cellar: :any_skip_relocation, big_sur:       "8588e886a30d37ff7acc0e9fd953aa34012671dd280beeab6b014472061f70be"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "49ac39e833668423c633543090215bb78fe5a7ec79539967cc398114a1d82e5a"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "604c5506a5ba5734a351ba82e1d5ba315f6dd233da4aa9d02740ca5b9b08b095"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.10/pause_0.1.10_darwin_arm64.tar.gz"
      sha256 "7a2a387927ca286ee0e7e98b3aa63cec1edbd763b4d0b7dcc9a4b606b8faa73b"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.10/pause_0.1.10_darwin_amd64.tar.gz"
      sha256 "1f1bfd64d5afa0b69321ffa27e92303efda84180d917cd30c6fe411b29dcc826"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.10/pause_0.1.10_linux_arm64.tar.gz"
      sha256 "aaedc4703efff673fb916e674fe459eec304e0f5dbc7bf7e31285dddbcf34c86"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.10/pause_0.1.10_linux_amd64.tar.gz"
      sha256 "9545c9abb2d624f30d2fe5967e1c8a24f22366616c6d7be123d431e5e1b8ebca"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
