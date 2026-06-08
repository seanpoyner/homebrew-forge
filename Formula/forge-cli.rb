class ForgeCli < Formula
  desc "LiteForge CLI for AI development (forge)"
  homepage "https://github.com/seanpoyner/liteforge"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.5/forge-cli-aarch64-apple-darwin.tar.gz"
      sha256 "10fe7b328c79e7d584a83340a868a92aa02dead7be29270ba8cb73afbeffdd0d"
    end
    on_intel do
      url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.5/forge-cli-x86_64-apple-darwin.tar.gz"
      sha256 "fed0e61d0281752f089dcd5b461362f4f77730edb9cd918b9ad3085d0edeeafe"
    end
  end

  on_linux do
    url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.5/forge-cli-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "dd32e4255b7797a74e0599960b15702807f5fc615af80bb990b03454308cdd47"
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match "forge", shell_output("#{bin}/forge --version")
  end
end
