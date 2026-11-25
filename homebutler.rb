class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.9.0/homebutler_1.9.0_darwin_arm64.tar.gz"
      sha256 "40f59a08cb4fd943ce8677a76c959141734214f68322ef56c49aa917c419230f"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.9.0/homebutler_1.9.0_darwin_amd64.tar.gz"
      sha256 "006621114fe44b9ff0100c584e1aaad2a8a44ec92f8fc570cb37061b9df105c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.9.0/homebutler_1.9.0_linux_arm64.tar.gz"
      sha256 "4503738e1d2a7010ed634a48a7ca7f5323c4a033417c2be093dd65240b6e330a"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.9.0/homebutler_1.9.0_linux_amd64.tar.gz"
      sha256 "b3772ab9374538453c9955ebb53f29fdd85810d55d20f4a1f466f4ad3be54d19"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
