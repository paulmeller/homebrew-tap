class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.6.tar.gz"
  sha256 "dbd2526d29d8fdc248a867a69177ee511197eadb673e616870c581190291a15d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.6", shell_output("#{bin}/sb --version")
  end
end
