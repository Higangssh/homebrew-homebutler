class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.16.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.16.0/homebutler_1.16.0_darwin_arm64.tar.gz"
      sha256 "32746c43644ffcc19439601e5e2eac8183e739797e9641fa081103a614b0dd9d"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.16.0/homebutler_1.16.0_darwin_amd64.tar.gz"
      sha256 "d4770aeb172978d1e08eea90a4752dc3e916b8284ebc8c2a04bd5f28e68c9f3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.16.0/homebutler_1.16.0_linux_arm64.tar.gz"
      sha256 "36d185bfaaed62061573e8c85efa351897314d4a7ab111df2fd8b34252f59b58"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.16.0/homebutler_1.16.0_linux_amd64.tar.gz"
      sha256 "43194fbea2ccce331693d6fe03636b6815131164903f377b0864f921c115efb9"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
