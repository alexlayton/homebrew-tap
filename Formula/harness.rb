class Harness < Formula
  desc "Fast terminal coding-agent harness"
  homepage "https://github.com/alexlayton/harness"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alexlayton/harness/releases/download/v0.2.0/harness-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "08980d6b39b4af92308aa6e816ac607211544e40dc00a32d694037f62fcd253f"
    end
    on_intel do
      url "https://github.com/alexlayton/harness/releases/download/v0.2.0/harness-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "a137d0fbb0bac4565ac5a3121b32c000d41ec4649e28a7ca6373be63758386bb"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/alexlayton/harness/releases/download/v0.2.0/harness-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1dc7419877a84424d48b8b2e45dfc5673053403d19d4eaa70858a06fdbfd1e9f"
    end
  end

  def install
    bin.install "harness"
  end

  test do
    assert_match "harness #{version}", shell_output("#{bin}/harness --version")
  end
end
