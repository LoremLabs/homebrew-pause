class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.8"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "d694bd1638357996431460f38cbbfe62198b6f8c8f8b2de8f3124872f3313a21"
    sha256 cellar: :any_skip_relocation, big_sur:       "f69cc6d2393889631fc11a4c8ff4f01bd40622c89cb4c0964d37c154791e5cd8"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "facf34e7a6c2049138729718bc7612f0a18694256600765201df9dba12cc7fe1"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0d64ad10cdada2ea1204c4de0e7eed16704e179ca5a5e2f7635094366da99936"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.8/pause_0.1.8_darwin_arm64.tar.gz"
      sha256 "4c24141d382701da9eee7aefccd589224820e112bc5cda49628a5d033e62db8d"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.8/pause_0.1.8_darwin_amd64.tar.gz"
      sha256 "a1303540d35102c6309560ed80f15bbb293919935388b4b8728bf1a09edc0d62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.8/pause_0.1.8_linux_arm64.tar.gz"
      sha256 "c9af47e428da5312860c6dcba7b0d63d615b707de526d8c09c8127abd3e24e72"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.8/pause_0.1.8_linux_amd64.tar.gz"
      sha256 "144379f820897aa3bc48eff85dee1dc2b2e668a3aabd22adeede2a7f45c06aaf"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
