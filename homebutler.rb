class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.12.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.1/homebutler_1.12.1_darwin_arm64.tar.gz"
      sha256 "b012e808f19127e460f22438db01d407e99b27eb417cbbd6cd4de3c9a7a4de0f"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.1/homebutler_1.12.1_darwin_amd64.tar.gz"
      sha256 "1d5f36ab88a7f2d4ac1333ab7f20a8f0b27ea528e0d8d6062adc92f6e10ebb41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.1/homebutler_1.12.1_linux_arm64.tar.gz"
      sha256 "213c1e05668ceabe892b3f5fdafd7685e48c98e13c8d92b116ddef935fca68e3"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.1/homebutler_1.12.1_linux_amd64.tar.gz"
      sha256 "8f014f00d5847703ecd6971d41e1bd72d4fac26d918b550d447a60786429b8b8"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
