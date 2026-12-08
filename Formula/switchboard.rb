class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.11.tar.gz"
  sha256 "4c06d11c78ca8cbfb82dae4996f8ef983afcb692a82c1ab32838d3c40b0a2a15"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.11", shell_output("#{bin}/sb --version")
  end
end
