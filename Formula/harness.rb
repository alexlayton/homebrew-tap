class Harness < Formula
  desc "Fast terminal coding-agent harness"
  homepage "https://github.com/alexlayton/harness"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alexlayton/harness/releases/download/v0.5.0/harness-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ec7dd4dbd58f77fabe7c5f39637c1809df07d622422f2870ff3f468adcf8705"
    end
    on_intel do
      url "https://github.com/alexlayton/harness/releases/download/v0.5.0/harness-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "7e9141e256e20c25cbaa4876ee9ec0c14b0f74f20a3ba68aa91ac6a3c0087b5a"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/alexlayton/harness/releases/download/v0.5.0/harness-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "63afdebcb1f6457d874f87c35b3a526142d160cfe3ace25a6d5e3924192d816e"
    end
  end

  def install
    bin.install "harness"
  end

  test do
    assert_match "harness #{version}", shell_output("#{bin}/harness --version")
  end
end
