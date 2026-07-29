class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.4.0/tokenpile_0.4.0_darwin_arm64.tar.gz"
      sha256 "283c9ff69aff843bbc52df540b213020036660f8d40b74d834fd9a311e5450af"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.4.0/tokenpile_0.4.0_darwin_amd64.tar.gz"
      sha256 "99c9baa15536defb6690bbc51295b153c65dad23386fd5e34fb4f64cc7f385bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.4.0/tokenpile_0.4.0_linux_arm64.tar.gz"
      sha256 "e5aabc85777c18e228afb77a9180f461e436c22b0465fa18bee26981a0f5141b"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.4.0/tokenpile_0.4.0_linux_amd64.tar.gz"
      sha256 "cdeb29ef4c84c2c845e6364b305ba4dbaf8a4a7d87ba8262140613df75f2e9ac"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
