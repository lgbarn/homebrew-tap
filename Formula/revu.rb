class Revu < Formula
  desc "Fast, memory-safe terminal diff/review tool"
  homepage "https://github.com/lgbarn/revu"
  version "0.7.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-apple-darwin.tar.gz"
      sha256 "e55f98bcc1ff136ca4fcf9608f4eb1ae75cbc3a7f526444910d2b8f3b878a56e"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-apple-darwin.tar.gz"
      sha256 "52556ad75ad56192d2a0a0b8100e87b8d7172b037c860e2c5a8510729121e0af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-aarch64-unknown-linux-musl.tar.gz"
      sha256 "610766cf8c18b957dfc3a98a0fc1d0078a9fb3be6ccc6181d952e132ce3c23db"
    end
    on_intel do
      url "https://github.com/lgbarn/revu/releases/download/v#{version}/revu-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b89dd77c05762c727bcfadf32a5d2750069c00b51cca3d4dc544da9b9f2fe5b7"
    end
  end

  def install
    bin.install "revu"
  end

  test do
    assert_match "revu", shell_output("#{bin}/revu --version")
  end
end
