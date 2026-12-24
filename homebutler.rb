class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.20.0/homebutler_1.20.0_darwin_arm64.tar.gz"
      sha256 "0e74fe64d7cd6410f23b6ee78970915d5cec013da9b5af8bc00dd7ec516bcb2a"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.20.0/homebutler_1.20.0_darwin_amd64.tar.gz"
      sha256 "01c8e5001257d6d712d5553aab5138d4cc0c53c4302ec73a92b1ae02aaf7e1a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.20.0/homebutler_1.20.0_linux_arm64.tar.gz"
      sha256 "a46a61d6fea748baefa74cfc4b83540c4d75cfb63e2115940ee62558d68a367f"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.20.0/homebutler_1.20.0_linux_amd64.tar.gz"
      sha256 "b51a6aaad383d6a0ed1a1ea4f0310f36e51176387e4f049bd747e5feeb568bc6"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
