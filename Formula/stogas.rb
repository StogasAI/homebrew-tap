# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.17/stogas-cli-v0.1.0-alpha.17-darwin-arm64.tar.gz"
      sha256 "c5004fccee3aea9b6da2ec220eadd607e880bf1c92ade063d7d70ccfd51f1532"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.17/stogas-cli-v0.1.0-alpha.17-darwin-amd64.tar.gz"
      sha256 "f2d2b8bc1c101fdb87a3093ae48392649045b7a69109cec2952699e30184d20b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.17/stogas-cli-v0.1.0-alpha.17-linux-arm64.tar.gz"
      sha256 "63097bf1ab32aa20a54e1bc1add3ff7839a2e2d222b9e5d886639b1cd950bb80"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.17/stogas-cli-v0.1.0-alpha.17-linux-amd64.tar.gz"
      sha256 "5a47a87d70ae454c36ab75b7921e0fad63c02aaf7b111e1a9665fc1033e1f617"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
