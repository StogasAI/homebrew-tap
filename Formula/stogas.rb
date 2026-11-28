# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.13/stogas-cli-v0.1.0-alpha.13-darwin-arm64.tar.gz"
      sha256 "6c54dad068ad244afc6e8822e9fa2ed40a26ebdfc6b744538058a38fa9665c25"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.13/stogas-cli-v0.1.0-alpha.13-darwin-amd64.tar.gz"
      sha256 "cf81c5b5bf6fef17ce77a25939cf838536c4046d4ee037473e18d6fc8f5a396b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.13/stogas-cli-v0.1.0-alpha.13-linux-arm64.tar.gz"
      sha256 "5044d191524f4a0dcae5095aacf8d17f9685f4e01f3c0e2d7186d6b5e2ce2b96"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.13/stogas-cli-v0.1.0-alpha.13-linux-amd64.tar.gz"
      sha256 "80fbde5460544efb22492354ee81c5de1ee56017d548942fa7ab0f38e1e388e8"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
