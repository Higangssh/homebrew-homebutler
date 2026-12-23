class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.17.0/homebutler_1.17.0_darwin_arm64.tar.gz"
      sha256 "27cd3e1c040fdffc6bc001c07dc0e20795e89a031b1a85ff6461212d1a880822"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.17.0/homebutler_1.17.0_darwin_amd64.tar.gz"
      sha256 "df4aa1aec80f6aabd10129a364a6ce20b50fdd637ef48fb26010331126b3c351"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.17.0/homebutler_1.17.0_linux_arm64.tar.gz"
      sha256 "fe3696a1a3273cc903b6d51f518e705e717e970abd08242443be926e4d0dab19"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.17.0/homebutler_1.17.0_linux_amd64.tar.gz"
      sha256 "e1f9218e9fdee52a0c5b41eda550f19b25ebb2f30bfae8495f88b914e62eab62"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
