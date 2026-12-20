class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.14.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.0/homebutler_1.14.0_darwin_arm64.tar.gz"
      sha256 "b720bd44c1f72b406d14722d6c01abc25534c521d65b92bcd3ebb9d8453f7eb3"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.0/homebutler_1.14.0_darwin_amd64.tar.gz"
      sha256 "8b6a5c960aae59e5991c152c965b8c67c24d8f0bcdf2a7dac10ff38631bbbed3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.0/homebutler_1.14.0_linux_arm64.tar.gz"
      sha256 "cc5dfc88e76dba379dfba7cb851a9a56a3f6c00b029ae528c8f3d5f141f51215"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.0/homebutler_1.14.0_linux_amd64.tar.gz"
      sha256 "8396bb03a9e8ee991599d8805cec8ae636565a2321ab05ed8944859b36c3ba4c"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
