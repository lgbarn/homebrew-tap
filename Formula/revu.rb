class Revu < Formula
  desc "Fast, memory-safe terminal diff/review tool"
  homepage "https://github.com/lgbarn/revu"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-apple-darwin.tar.gz"
      sha256 "91543b461f0e3c318caa2d19ee54b2b64337710c776b7d787a7426fc40ac6685"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-apple-darwin.tar.gz"
      sha256 "ef66f6bdb9c20597c1d707a4d68150be58dc7c47d597884020da22175a907143"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "181b47e83f001dc55072e4313d9f565f02bd5b6f30309af01812c2200e4650d0"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "07dd650dedfaee252bd87d942edf4111cae50225a6115e9f10e6e2e3e60abdea"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match "revu", shell_output("#{bin}/revu --version")
  end
end
