# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.14/stogas-cli-v0.1.0-alpha.14-darwin-arm64.tar.gz"
      sha256 "dac4015a95b578c81b58c96e614d52fefaca80058e46727024461cae1d76b2ed"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.14/stogas-cli-v0.1.0-alpha.14-darwin-amd64.tar.gz"
      sha256 "bdae29ca3cbc55fbfeefeb5476032ebd4f944b2ad6d8d25fe1ab9fd88653a011"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.14/stogas-cli-v0.1.0-alpha.14-linux-arm64.tar.gz"
      sha256 "444113d685f0ba7e041654eb475e41dad9350aeeeb0d45a0c43276160f67b22c"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.14/stogas-cli-v0.1.0-alpha.14-linux-amd64.tar.gz"
      sha256 "8c2e40d2f7a4eba5842b6d6921b779853eee84e0c9397ef21900c3c9c9b96661"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
