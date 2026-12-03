class Aboutmac < Formula
  desc "About This Mac in your terminal: a fastfetch-style system summary"
  homepage "https://github.com/MISHANDLED/aboutmac"
  url "https://github.com/MISHANDLED/aboutmac/releases/download/v0.3.0/aboutmac-0.3.0-macos-arm64.tar.gz"
  sha256 "1888c3c0f5b1a79fa54450f36be71d9655489b661bef428adeb2d8a6eaa7a2f9"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "aboutmac"
  end

  test do
    assert_match "aboutmac #{version}", shell_output("#{bin}/aboutmac --version")
    assert_match "OS", shell_output("#{bin}/aboutmac --no-logo")
  end
end
