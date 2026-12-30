class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.21.0/homebutler_1.21.0_darwin_arm64.tar.gz"
      sha256 "9977ec6cf59b9e2a449633d3cfceaa77e9dd26d8520317d2919e195548ed6d0c"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.21.0/homebutler_1.21.0_darwin_amd64.tar.gz"
      sha256 "699f85d48b3ce583ae3505f6024c22dd45ba803d3f9ef441eaf2c60be0bde741"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.21.0/homebutler_1.21.0_linux_arm64.tar.gz"
      sha256 "328a140e24e9826edf24fe4cafd6d0713614a61adad009dde68ef7beb619cccb"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.21.0/homebutler_1.21.0_linux_amd64.tar.gz"
      sha256 "fba01c57a6b5f696703b1fd0cbbacb5ef8c6305bcb6c8452255a8734ba295778"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
