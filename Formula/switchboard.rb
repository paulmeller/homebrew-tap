class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.10.tar.gz"
  sha256 "2ec629a87614b3429856d4a5e6a33555259bbc2fedb1d7d40154bf6d86d3c1e4"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.10", shell_output("#{bin}/sb --version")
  end
end
