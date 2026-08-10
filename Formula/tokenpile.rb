class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.5.0/tokenpile_0.5.0_darwin_arm64.tar.gz"
      sha256 "a90c836757b95fbb4a3d1cfd029c4d1f48b8a0b5632227f61e311f294231b821"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.5.0/tokenpile_0.5.0_darwin_amd64.tar.gz"
      sha256 "d5801f27aac668b3358d6aca5cbc1ca44cf1453e0ab56c933d4bfe552810f3cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.5.0/tokenpile_0.5.0_linux_arm64.tar.gz"
      sha256 "1dd424949cd2c719ae9d34bd835f1413f55b9a915fa47b248907870ea336d201"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.5.0/tokenpile_0.5.0_linux_amd64.tar.gz"
      sha256 "1ed37be7f208cf9a70e7e602037eda4c4cc6a63b06eb9485e7fb799ae6bd15be"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
