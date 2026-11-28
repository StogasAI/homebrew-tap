# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.12/stogas-cli-v0.1.0-alpha.12-darwin-arm64.tar.gz"
      sha256 "d9066ce9f63772756cb0812002cfae1b7742c3bb6bc75eec15f22ebe25b85c04"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.12/stogas-cli-v0.1.0-alpha.12-darwin-amd64.tar.gz"
      sha256 "8e450858f0663952274342768d7740340c72f2274625e41f61795d1a5436ddfe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.12/stogas-cli-v0.1.0-alpha.12-linux-arm64.tar.gz"
      sha256 "215dae5c995f35cf11ff8913184111ce7d1fcabf49e1b7fe75f576166aa2085d"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.12/stogas-cli-v0.1.0-alpha.12-linux-amd64.tar.gz"
      sha256 "cd3cfafc51aa361cef234b4caadc73452d18e6338a4498aa50a64f4b772fc2da"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
