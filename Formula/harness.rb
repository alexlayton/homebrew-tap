class Harness < Formula
  desc "A fast coding agent for meat proxies"
  homepage "https://github.com/alexlayton/harness"
  url "https://github.com/alexlayton/harness/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "4f4324a026c28840a8eef2ee1db21f3e5cf4968d5bc5308771e7e59122b9a860"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/agent")
  end

  test do
    assert_match "harness #{version}", shell_output("#{bin}/harness --version")
  end
end
