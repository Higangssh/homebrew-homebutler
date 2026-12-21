class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.14.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.1/homebutler_1.14.1_darwin_arm64.tar.gz"
      sha256 "07b71c25ddb0a116a5754abe9bf7bccd8961390aaee3dd878787500398da6db6"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.1/homebutler_1.14.1_darwin_amd64.tar.gz"
      sha256 "665d6f61a949188b46d95a65ddae1f86e36dcf029fa52b3142e6a79a65a7ec12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.1/homebutler_1.14.1_linux_arm64.tar.gz"
      sha256 "d202f7e4a8fef3e851003235d023ec34033ee8d2d3a624e435b2766e51193b58"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.14.1/homebutler_1.14.1_linux_amd64.tar.gz"
      sha256 "584d87208f0a3b4878cc85b8662cec77e7e59703658cf1935952713fa7a21a60"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
