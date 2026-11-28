# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.11/stogas-cli-v0.1.0-alpha.11-darwin-arm64.tar.gz"
      sha256 "8f1a7099b9edcb065953bde2fc2e4d6a01dce2d07651143fe78f8e2cb5b411c1"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.11/stogas-cli-v0.1.0-alpha.11-darwin-amd64.tar.gz"
      sha256 "c4e1c47670891805cdb483b5e5423132756ffa64ebe507990dbd90a59f7fbe82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.11/stogas-cli-v0.1.0-alpha.11-linux-arm64.tar.gz"
      sha256 "534e719eba3f8c813b26a4c4b59976e0d09fd365c1fb8afa759ef52269e8c477"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.11/stogas-cli-v0.1.0-alpha.11-linux-amd64.tar.gz"
      sha256 "b91bdc18b28e57dff62a117e297bb8e3e25f98c3d47678c1a242d05a3346ecb7"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
