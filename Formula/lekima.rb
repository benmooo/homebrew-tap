class Lekima < Formula
  desc "Terminal-native NetEase Cloud Music player, vim-first and agent-native"
  homepage "https://github.com/benmooo/lekima"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/benmooo/lekima/releases/download/v0.14.0/lekima-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ed8ae9d687ac74379e314bdbab58b6b2cbe5ae20c930eee3945a2ff8ac62461"
    end
    on_intel do
      url "https://github.com/benmooo/lekima/releases/download/v0.14.0/lekima-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "e977d9a0aa9bc8a8fbbb81327a882758c4a3c934e2df68f9579a8a1e737db06a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/benmooo/lekima/releases/download/v0.14.0/lekima-0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5f6a96f8d6aa751cb9593c9d678c11a87ed0c5ff0e807f2627af696196e2decc"
    end
    on_intel do
      url "https://github.com/benmooo/lekima/releases/download/v0.14.0/lekima-0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc3c3eab72e364f443ec48d0953d7e56600c2d5dcd9388d540215e0eaf95f11e"
    end
  end

  def install
    bin.install "lekima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lekima --version")
  end
end
