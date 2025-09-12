class Swiftlings < Formula
  desc "Small exercises to get you used to reading and writing Swift code"
  homepage "https://github.com/tornikegomareli/swiftlings"
  url "https://github.com/tornikegomareli/swiftlings/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "485cf134492a75b73e63b96a0b334779c82d469747db06562ed02da8d0bd0bf6"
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