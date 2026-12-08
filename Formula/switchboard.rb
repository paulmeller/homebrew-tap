class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "69c2142aca4d97be505b42bfc98be8629af5b33e494bd367ef2d04af5a48f78a"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.5", shell_output("#{bin}/sb --version")
  end
end
