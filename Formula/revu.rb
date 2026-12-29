class Revu < Formula
  desc "Fast, memory-safe terminal diff/review tool"
  homepage "https://github.com/lgbarn/revu"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-apple-darwin.tar.gz"
      sha256 "9aff542910e81b8008433b29acde1df8d5ac5f3d4405c02c6b800cdf441a3dba"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-apple-darwin.tar.gz"
      sha256 "a80e6e998b824c6e510dc954cd0e553e42ace75e04b9252f91294f38d9b4c8a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6f44e89dada39c03276c6d17c75b667f9c0bc5e72ae442e217048967fc179e33"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9a576c51e2b2c0c481f260810a8ff3a3b5e7782221cc987045d4d2323e4fe13"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match "revu", shell_output("#{bin}/revu --version")
  end
end
