class Harness < Formula
  desc "Fast terminal coding-agent harness"
  homepage "https://github.com/alexlayton/harness"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alexlayton/harness/releases/download/v0.14.3/harness-v0.14.3-aarch64-apple-darwin.tar.gz"
      sha256 "0942d2b518e74d542b2e9fdaa2a658e107b56e12dc0ceda379c7b7a5fe6c3930"
    end
    on_intel do
      url "https://github.com/alexlayton/harness/releases/download/v0.14.3/harness-v0.14.3-x86_64-apple-darwin.tar.gz"
      sha256 "c31cc660f7f4b91c9bb15d1d41dfe4801bc5dc70430ae26e50321253e1dae30f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alexlayton/harness/releases/download/v0.14.3/harness-v0.14.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3411234711dda0df7bc9871ff18d59b584096764c44cf6c143486c2868d15f03"
    end
    on_intel do
      url "https://github.com/alexlayton/harness/releases/download/v0.14.3/harness-v0.14.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "842b46b8d454534e40a9a65a341e2fa7e5ffb8ecf9a5474372df7c4958091cc4"
    end
  end

  def install
    bin.install "harness"
  end

  test do
    assert_match "harness #{version}", shell_output("#{bin}/harness --version")
  end
end
