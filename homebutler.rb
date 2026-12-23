class Homebutler < Formula
  desc "Tells you what changed on your server, and only what is worth telling"
  homepage "https://github.com/Higangssh/homebutler"
  version "1.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.18.0/homebutler_1.18.0_darwin_arm64.tar.gz"
      sha256 "6e408985583ecccb4430bcfbf803e14689850f5fc20a0d58503ff03e511f891b"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.18.0/homebutler_1.18.0_darwin_amd64.tar.gz"
      sha256 "fc2e21eb0aaf7d109e71382f6b8f54b4c6b648420748fba00b8a9d37bbebaf01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.18.0/homebutler_1.18.0_linux_arm64.tar.gz"
      sha256 "cb4868bef7077bdfba9194397876f6b2dfdbb5901b8b6da2ed601476bbae5954"
    end
    on_intel do
      url "https://github.com/Higangssh/homebutler/releases/download/v1.18.0/homebutler_1.18.0_linux_amd64.tar.gz"
      sha256 "57342f14b0c8c786fcfbaf3a124467527ef931eda7066159e884565d8ea68f85"
    end
  end

  def install
    bin.install "homebutler"
  end

  test do
    assert_match "homebutler", shell_output("#{bin}/homebutler version")
  end
end
