class ForgeCli < Formula
  desc "LiteForge CLI for AI development (forge)"
  homepage "https://github.com/seanpoyner/liteforge"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.4/forge-cli-aarch64-apple-darwin.tar.gz"
      sha256 "44007f26e917c456b0feef1f574c800f9801ebb69bb6cf5dbadecdc047f8304d"
    end
    on_intel do
      url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.4/forge-cli-x86_64-apple-darwin.tar.gz"
      sha256 "b9f63531b92e561dc878938434b1a941c0ec11567d1655f8fe1dd10d8951593f"
    end
  end

  on_linux do
    url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.4/forge-cli-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "76468c8a75b70657e0a4d3d499f111c10f30aee52e82577fb918cb5b6ff982dd"
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match "forge", shell_output("#{bin}/forge --version")
  end
end
