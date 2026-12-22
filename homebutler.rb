class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.15.0/homebutler_1.15.0_darwin_arm64.tar.gz"
      sha256 "dee85a8673a230f722672dec2aeb701534f7337eccbb7a462a38fd0eca077665"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.15.0/homebutler_1.15.0_darwin_amd64.tar.gz"
      sha256 "b2d39564f312bfbaf379de6a229200b9c0f9390e051783dc70c75467c00330d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.15.0/homebutler_1.15.0_linux_arm64.tar.gz"
      sha256 "f3c487727e6423573535d4e7fea6182c2ec8f402fc65cc0cdc2604b19decd8a8"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.15.0/homebutler_1.15.0_linux_amd64.tar.gz"
      sha256 "1dd0ae4e6c866b5e51e6faaa0a4fbe2dd15d38bd9972a8c77df5eaefbf3efb09"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
