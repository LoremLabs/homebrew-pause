class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.12"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "68c62ba9dca9e4ef500ff716118c6192d09081d17e074c542d52a6a35cb2bf5b"
    sha256 cellar: :any_skip_relocation, big_sur:       "1de7dc8725251ccfac52bc12bbe97a3d7ef7e10b1cc573bc8e3fc95d63dc7b67"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "4d2c4aa3db39b08f82ae437a31e1cabd16ac4925d7d6748e258cef868ca8e5ad"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "12e20fdaf62ea220790939af7ad6419d35f239ea8064aed48b16826986836659"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.12/pause_0.1.12_darwin_arm64.tar.gz"
      sha256 "22bc6ee8bf974be8ded943c96e23ca188688ad413ad0515038f529175d5d607c"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.12/pause_0.1.12_darwin_amd64.tar.gz"
      sha256 "e2cb261401fb07626ed0280ef76640604db7bb4af7d0a08b0dc63bf9d542428d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.12/pause_0.1.12_linux_arm64.tar.gz"
      sha256 "55fe2e63c9ef2ad70b0c170ed7d43606c25f703648e32b0e8ce6741512c030cc"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.12/pause_0.1.12_linux_amd64.tar.gz"
      sha256 "58757c6bc8a378e9ffa3252358a3dcb3b2efe404ffa8239cc10209edb7c91a17"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
