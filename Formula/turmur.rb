class Turmur < Formula
  desc "Animate text art in your terminal"
  homepage "https://github.com/thevilledev/turmur"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/thevilledev/turmur/releases/download/v#{version}/turmur-macos-arm64.tar.gz"
    sha256 "9acab43346a780a8349fe41fd3695b8e7a0da90bbef70d66f9ffd972267a4c0a"
  end

  on_linux do
    on_arm do
      url "https://github.com/thevilledev/turmur/releases/download/v#{version}/turmur-linux-arm64.tar.gz"
      sha256 "f4d18fede33658afebf0eeb9c7259f617b21de9b19b09a0623fd4783de96f98a"
    end
    on_intel do
      url "https://github.com/thevilledev/turmur/releases/download/v#{version}/turmur-linux-x86_64.tar.gz"
      sha256 "cae2aa817c5c7c13e5277c8b832750c4616fb54541a068602a4d4cbe4e20faf0"
    end
  end

  def install
    bin.install "turmur"
    pkgshare.install "pictures"
    doc.install "LICENSE", "NOTICE", "blood"
  end

  test do
    assert_equal (pkgshare/"pictures/whale.txt").read, shell_output("#{bin}/turmur")
  end
end
