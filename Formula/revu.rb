class Revu < Formula
  desc "Fast, memory-safe terminal diff/review tool"
  homepage "https://github.com/lgbarn/revu"
  version "0.5.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-apple-darwin.tar.gz"
      sha256 "594740c96de6104349ba4b38f9a2605efbaee1040a3dc39fa40496968b2df886"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-apple-darwin.tar.gz"
      sha256 "9bbfbfbabcbcf8ceeb367fbb047109af2bf75f0b658f37c7ffc960267b009d10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "04e546d4b3ca0ae738604dc7821fe15574ef1ec59996d60b5285a76694b4de64"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae7e73fbab842a3737878eab63e4cd9dea5916794e01e8b9a7d40f4a79e43909"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match "revu", shell_output("#{bin}/revu --version")
  end
end
