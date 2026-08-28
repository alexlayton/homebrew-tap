class Harness < Formula
  desc "Fast terminal coding-agent harness"
  homepage "https://github.com/alexlayton/harness"
  url "https://github.com/alexlayton/harness/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "b389d2c540eb658d9568b7d463be91ada7a2ff4e2daba597bed6c462d66aef71"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--profile", "fast-release", *std_cargo_args(path: "crates/harness")
  end

  test do
    assert_match "harness #{version}", shell_output("#{bin}/harness --version")
  end
end
