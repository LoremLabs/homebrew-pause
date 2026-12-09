class Pause < Formula
  desc "Chat with other developers while your coding agent works"
  homepage "https://www.paus.ing"
  license "MIT"

  # Prebuilt kegs from the release. Pouring one skips Homebrew's
  # build-from-source checks, so no Command Line Tools are needed.
  bottle do
    root_url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.9"
    sha256 cellar: :any_skip_relocation, arm64_big_sur: "3a8f803968c628708aa6d1d1a12f8537828fb8095db4d1a56f156d5b63314a6e"
    sha256 cellar: :any_skip_relocation, big_sur:       "d9997457fa850b354285674156655d480405562d95081cadd58c06d3df7e9520"
    sha256 cellar: :any_skip_relocation, arm64_linux:   "5876a73d5abb3e0513a168b9447658042c26126d58cd3799f0a6fc19c32da6b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "0406f8f3f8b80e76bc6c25bf7376afe1fb2888d6b8ec0750cb9374f49f6cb15b"
  end

  on_macos do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.9/pause_0.1.9_darwin_arm64.tar.gz"
      sha256 "d8b12cb1a856ddfeb5e9c5eb4e6c4cde699c308290553e465e3cc564be2d9f2b"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.9/pause_0.1.9_darwin_amd64.tar.gz"
      sha256 "f9453ce1eb73737d636e5e234d894893acc135de8ba75b5ed8a0c0ed3c341984"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.9/pause_0.1.9_linux_arm64.tar.gz"
      sha256 "e71b01de831a13272cd95ee9df53c71edd74d392fc26e4d963b3cf1da650afd2"
    end
    on_intel do
      url "https://github.com/LoremLabs/homebrew-pausing/releases/download/v0.1.9/pause_0.1.9_linux_amd64.tar.gz"
      sha256 "a4ed80677ecfe5d83a7fba6c9472b38915739b34a2b5c6f432419d9d2d2bcb24"
    end
  end

  def install
    bin.install "pause"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pause version")
  end
end
