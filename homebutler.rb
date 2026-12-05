class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.11.0/homebutler_1.11.0_darwin_arm64.tar.gz"
      sha256 "c505aaff5b1cb02046b5f257886184e287c50cc1162a8a0b08393134bd82a3a2"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.11.0/homebutler_1.11.0_darwin_amd64.tar.gz"
      sha256 "d4ae25d27cc0be6abe55a529a8ee1d6063431724e44afca4fc82d39cd4d3b294"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.11.0/homebutler_1.11.0_linux_arm64.tar.gz"
      sha256 "2d54ac03033bd7d816bac97bfb77ec3e182895ed97c37f74b9e341c97232295c"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.11.0/homebutler_1.11.0_linux_amd64.tar.gz"
      sha256 "458bba3a8ad03a0db20a019a8a6164037fcbf0b1f7c741f8df69545a6a09fa59"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
