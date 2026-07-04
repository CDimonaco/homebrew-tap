class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.0/tokenpile_0.1.0_darwin_arm64.tar.gz"
      sha256 "80b38bdb201bf9bf27fa9183409bccf41ebc4546a79e71de9f046c15242a3a9f"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.0/tokenpile_0.1.0_darwin_amd64.tar.gz"
      sha256 "c2c2422be639c2a1cf9c2fa3eee59be2cfe758868753368dc12b69deaf13ac4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.0/tokenpile_0.1.0_linux_arm64.tar.gz"
      sha256 "cb5b3c8e271ea66f31d314ab1e99d5b75000a7fb35fcaf37fee2d875047a1bc2"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.0/tokenpile_0.1.0_linux_amd64.tar.gz"
      sha256 "d1eeefed5e24606f4f28f1af26cffa0180e0662eb6ed09bb1119d5ad7871e965"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
