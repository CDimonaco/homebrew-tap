class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.1/tokenpile_0.1.1_darwin_arm64.tar.gz"
      sha256 "baeda3e0573c91ff389378d2f71b454777ebcd00170b08268499cc63fe16287b"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.1/tokenpile_0.1.1_darwin_amd64.tar.gz"
      sha256 "463a4b43ab8e4b57df313631c9ca43300a9cf655a77bbfcf91975f7ba46864b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.1/tokenpile_0.1.1_linux_arm64.tar.gz"
      sha256 "652b1d5cb182ef4e58b8ae1248e4d2bd710537ffc7a2c713b16a811786ff92a1"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.1/tokenpile_0.1.1_linux_amd64.tar.gz"
      sha256 "45c49d60dba57601e421d131b80ad188d409d2dfa1662ff6e4463a5a7e1d63f3"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
