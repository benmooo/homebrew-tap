class Lekima < Formula
  desc "Terminal-native NetEase Cloud Music player, vim-first and agent-native"
  homepage "https://github.com/benmooo/lekima"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/benmooo/lekima/releases/download/v0.15.0/lekima-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ef87fff8fb6665632f3d7e0f46b0dbbb36472accf9792932bbf0a4b1b1d9812"
    end
    on_intel do
      url "https://github.com/benmooo/lekima/releases/download/v0.15.0/lekima-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "7f6324f1a4a02ec175d3275f236c6a08870001e0545234b0c2f2026a709931e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/benmooo/lekima/releases/download/v0.15.0/lekima-0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90e5e747f8c08b632c1f5f5e91a2d6c7ea6f4c9ff9d2d19f6328cbe73dfc53b4"
    end
    on_intel do
      url "https://github.com/benmooo/lekima/releases/download/v0.15.0/lekima-0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71e479455cba40b6ca47c038d1acb21a3261a9379b0491b6370fcd4f35421fcd"
    end
  end

  def install
    bin.install "lekima"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lekima --version")
  end
end
