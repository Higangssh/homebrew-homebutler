class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.13.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.13.0/homebutler_1.13.0_darwin_arm64.tar.gz"
      sha256 "2904081957fad3e0c3d9c69040f859d1261d0fe01d5116bdc1c784b10c3ad791"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.13.0/homebutler_1.13.0_darwin_amd64.tar.gz"
      sha256 "2a0250f852692c7340290eed0a173394e7c24f2b5e58895dd46ffa3956ab9271"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.13.0/homebutler_1.13.0_linux_arm64.tar.gz"
      sha256 "061314d994c541ccb56e5a8702a5473d90b1511a18df1bf96103d4097410f700"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.13.0/homebutler_1.13.0_linux_amd64.tar.gz"
      sha256 "7640785d7eb7c96cae488583e3458eae8e3ebba5661c988aa38ea99f648a8855"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
