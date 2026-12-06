class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.0/homebutler_1.12.0_darwin_arm64.tar.gz"
      sha256 "a434d36ab05a5003fc68fbc40e8d59591d163defb2a5b119d4bac7c6d613593c"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.0/homebutler_1.12.0_darwin_amd64.tar.gz"
      sha256 "d7c1f25feb4c7478ad7cebe30148988eb0a72b793cee1752b40bc76b0e7fda2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.0/homebutler_1.12.0_linux_arm64.tar.gz"
      sha256 "2cd3e4bd5d9f0ce1bd91459702528e7ee786988e27920975b40e36cb1cb8a1d5"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.12.0/homebutler_1.12.0_linux_amd64.tar.gz"
      sha256 "fa7ad11f56c1bfb8d30b118f806949cdfae06f90ab07e6e3824fae689365bef1"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
