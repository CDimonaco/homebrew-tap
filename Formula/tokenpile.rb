class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.2/tokenpile_0.1.2_darwin_arm64.tar.gz"
      sha256 "ee27116cb8d7918cf5184af1a42c93fba36cf6441cc31b7336aad1197746d783"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.2/tokenpile_0.1.2_darwin_amd64.tar.gz"
      sha256 "17f0198f02e26a2137087a7bb61f76c54264182eb7c9723edc9ff67bf478c4b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.2/tokenpile_0.1.2_linux_arm64.tar.gz"
      sha256 "488aec5c71c6fda27ed112c621573ce0980d5d810a439eca0f21f5d2bdc07bf8"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.1.2/tokenpile_0.1.2_linux_amd64.tar.gz"
      sha256 "79b64c6cdd7db01d0f37cacec25a8d534806a826ec65f25abfeda2febc772e8c"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
