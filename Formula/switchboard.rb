class Switchboard < Formula
  desc "Launch the right coding CLI on the right account"
  homepage "https://github.com/paulmeller/switchboard"
  url "https://github.com/paulmeller/switchboard/archive/refs/tags/v0.1.8.tar.gz"
  sha256 "56d1e5b4af2dfca3865701db24324d47adddfba400858c32c6d9f3ff956c8f9f"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"sb"), "./cmd/sb"
  end

  test do
    assert_match "0.1.8", shell_output("#{bin}/sb --version")
  end
end
