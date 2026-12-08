class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.7.tar.gz"
  sha256 "fe6a3586df7f590d2c5038fb718845b5dda3602bcb19fa290a98987238f2b0b2"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.7", shell_output("#{bin}/sb --version")
  end
end
