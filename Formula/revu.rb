class Revu < Formula
  desc "Fast, memory-safe terminal diff/review tool"
  homepage "https://github.com/lgbarn/revu"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-apple-darwin.tar.gz"
      sha256 "cce5904593d7eacf3c6acb9e55ff2fd91d314fc21f82754f32b191c21d401aa9"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-apple-darwin.tar.gz"
      sha256 "6538e78af5648485bb77563df07f4fe2cdba465b402ee75815de284bd11b0e59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bf90cec9cff8632e4617208e78c0a00a61e0286e3ffdd45c86394ab8da7872af"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f697b2e4f091ed8e594e4b1eae19163012c4fa6810f3358421f3fa0a03384fb6"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match "revu", shell_output("#{bin}/revu --version")
  end
end
