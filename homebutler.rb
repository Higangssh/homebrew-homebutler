class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.10.0/homebutler_1.10.0_darwin_arm64.tar.gz"
      sha256 "fe5f2b9ca7e15fa9b5c4f169a9ceb58f349b317dde55925bf4661b60ed10e3cf"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.10.0/homebutler_1.10.0_darwin_amd64.tar.gz"
      sha256 "d50af91ef2aedc907059d2ad1545ef2cbe6249c7e62d511ce1c45b8d4fdab2e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.10.0/homebutler_1.10.0_linux_arm64.tar.gz"
      sha256 "52df315731e12c0eefdf84459551962af77dcd3aa9cd1a56490d5f32e7772342"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.10.0/homebutler_1.10.0_linux_amd64.tar.gz"
      sha256 "0287cc7ac5a078aaf36b5863d42eee960fc65ab87a58f3b2eb3d1f8684a06256"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
