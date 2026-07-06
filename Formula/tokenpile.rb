class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.3.0/tokenpile_0.3.0_darwin_arm64.tar.gz"
      sha256 "a416579407e2babe51dc0c9c1bb8c33e8750fd08f539a48eee2d1b9f344b388b"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.3.0/tokenpile_0.3.0_darwin_amd64.tar.gz"
      sha256 "e31711bc2f235a2a97a474a150ad52c57dd2f11a97d8a245f3e47c7e47dff49c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.3.0/tokenpile_0.3.0_linux_arm64.tar.gz"
      sha256 "f108bf9d75db12ca34113d4e087398b55e123965969ec971bdd59c91e6c0ddb5"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.3.0/tokenpile_0.3.0_linux_amd64.tar.gz"
      sha256 "0f4a6966d8450cfc0ab16bd6b9d6795cd11ae882a903cfafb06e1c93e30d2ab2"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
