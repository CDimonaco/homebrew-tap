class Tokenpile < Formula
  desc "Track LLM token usage and cost per GitHub issue"
  homepage "https://github.com/cdimonaco/tokenpile"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.2.0/tokenpile_0.2.0_darwin_arm64.tar.gz"
      sha256 "daa1539dfab55daf9fcce605169ae59e6ddcdb68838716dcaddb79b18fc8269d"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.2.0/tokenpile_0.2.0_darwin_amd64.tar.gz"
      sha256 "75b725ccab2ee88223dc9a252c096cdacd4614c617b9a084cc0f9c8298ecf930"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.2.0/tokenpile_0.2.0_linux_arm64.tar.gz"
      sha256 "d8e9e6590d9e39ff7e78bd722f50e6559e9907f5181afda691fc758153eac970"
    end
    on_intel do
      url "https://github.com/CDimonaco/tokenpile/releases/download/v0.2.0/tokenpile_0.2.0_linux_amd64.tar.gz"
      sha256 "77a898fed42136ceb0a29709b0d7e652a6b722d9c599c18e7ff0b4b0952f2b33"
    end
  end

  def install
    bin.install "tokenpile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokenpile --version")
  end
end
