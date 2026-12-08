class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.9.tar.gz"
  sha256 "45e4fe7fa972d7fb21aa1cf51b17e1be0d813ef3544ec40a66cef2f0aa5ab533"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.9", shell_output("#{bin}/sb --version")
  end
end
