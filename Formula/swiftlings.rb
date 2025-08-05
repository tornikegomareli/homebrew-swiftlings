class Swiftlings < Formula
  desc "Small exercises to get you used to reading and writing Swift code"
  homepage "https://github.com/tornikegomareli/swiftlings"
  url "https://github.com/tornikegomareli/swiftlings/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "78bfa780671ef2c1c432003e5d92a26d522ad9cf8b9f44a4be46f39989378e32"
  license "MIT"
  head "https://github.com/tornikegomareli/swiftlings.git", branch: "main"

  depends_on xcode: ["14.0", :build]
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release"
    bin.install ".build/release/swiftlings"
  end

  test do
    system "#{bin}/swiftlings", "--version"
  end
end