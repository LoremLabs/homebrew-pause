class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "0742e0427a8bf6d19e88139430ca07279f139939721609e3cf4cf4e28ab73297"
    sha256 cellar: :any_skip_relocation, big_sur:       "a6d1e644b5428b7e09b73aabd04c74a95f7b44e33086c966e11032498f043d9f"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "56befad681778f4a16cb0b94ed6fad5518240fa2208a3906cb97794311f8fc00"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "8f2f55bd34cb6d904906a394c89234ca572d11e8c49d48820f1e1158b42ebf75"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.2/pause_0.1.2_darwin_arm64.tar.gz"
      sha256 "c0d48f182656a6a74c302274dde70f727f5bdeb579d1b5ca8aa26b8bfcc6c9e2"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.2/pause_0.1.2_darwin_amd64.tar.gz"
      sha256 "47da2369ed8038f01ef77d0a8f00879945cc17d51d1ac4b731d2e403d65aaaec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.2/pause_0.1.2_linux_arm64.tar.gz"
      sha256 "5c59a11324cb9759061108335513ad51383d7b9952d47626d826f55b56f94884"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.2/pause_0.1.2_linux_amd64.tar.gz"
      sha256 "02e7773955c59ec68b4d0650598a02a984d823a0e8f44e7e6ae5da2af732b4f1"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
