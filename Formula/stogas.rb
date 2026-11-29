# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.15/stogas-cli-v0.1.0-alpha.15-darwin-arm64.tar.gz"
      sha256 "cd32b3fb1bef86907a5220639afeeae90c82ea388a502812c81f51748251c343"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.15/stogas-cli-v0.1.0-alpha.15-darwin-amd64.tar.gz"
      sha256 "b9c29efa60b7f4efe1ed70e805795bd3fcdaee2169713caaafb091ae86f7d69f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.15/stogas-cli-v0.1.0-alpha.15-linux-arm64.tar.gz"
      sha256 "4c07cfa4a41223262345787d6a0d3833965e8df8729d0d431484558c45cfed39"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.15/stogas-cli-v0.1.0-alpha.15-linux-amd64.tar.gz"
      sha256 "af4ed7ad908931ac9ab041c15529e13404b03efd136071058bb7a4543c639f7b"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
