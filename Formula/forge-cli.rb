class ForgeCli < Formula
  desc "LiteForge CLI for AI development (forge)"
  homepage "https://github.com/seanpoyner/liteforge"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.3/forge-cli-aarch64-apple-darwin.tar.gz"
      sha256 "d5c301befa9ba34861982ed5145a172c0ea9609c0013492e934561ee69f9b164"
    end
    on_intel do
      url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.3/forge-cli-x86_64-apple-darwin.tar.gz"
      sha256 "104e6376c591ca455c30da604fbf389f0898a824e6057e633683b9b6dc66ea82"
    end
  end

  on_linux do
    url "https://github.com/seanpoyner/liteforge/releases/download/v0.2.3/forge-cli-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f67c7697ab1060228ab6a79ff7cd152006e8d50262c7ca80e76e5db98d46d1ed"
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match "forge", shell_output("#{bin}/forge --version")
  end
end
