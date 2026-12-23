class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.19.0/homebutler_1.19.0_darwin_arm64.tar.gz"
      sha256 "4bcbbeb4bb67df42d5408b785e7ff15f607f92a3cdb151b2a0262d4cf9d8f784"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.19.0/homebutler_1.19.0_darwin_amd64.tar.gz"
      sha256 "f24d6b2e3addd3a3cbe1116b449279b462bf76a42e094c9468b7ed7b04f86f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.19.0/homebutler_1.19.0_linux_arm64.tar.gz"
      sha256 "6a0aa6cdd1922f55181c067108257e5f28773c67fbc9ee5cfb5fcb8a0ec2d349"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.19.0/homebutler_1.19.0_linux_amd64.tar.gz"
      sha256 "738866e8c17f0aad6b3b4a39a0c5cae81988f067a3f43054a4324139d3993960"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
