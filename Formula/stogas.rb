# Generated from each https://github.com/StogasAI/stogas release; edits here are overwritten.
class Stogas < Formula
  desc "Verified local endpoint, sign-up and offline checks for the Stogas AI gateway"
  homepage "https://stogas.ai"
  license "Apache-2.0"

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.6/stogas-cli-v0.1.0-alpha.6-darwin-arm64.tar.gz"
      sha256 "c21def8d72a6077b815e3bad3086b61afc9215efbea53aa7ededd2ac006a6169"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.6/stogas-cli-v0.1.0-alpha.6-darwin-amd64.tar.gz"
      sha256 "e0bcc2d825748f4e4922f56342e664bc82c2cd9111b0796571ccdb1eef734f48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.6/stogas-cli-v0.1.0-alpha.6-linux-arm64.tar.gz"
      sha256 "60ce0b20378dbb160536910d6f3838179918d425eb9448604750e40019304c07"
    end
    on_intel do
      url "https://github.com/StogasAI/stogas/releases/download/v0.1.0-alpha.6/stogas-cli-v0.1.0-alpha.6-linux-amd64.tar.gz"
      sha256 "1f1df9cde1e63803bb198b6fe342b61a9322e7fb4f02a072bf49b88ba9720649"
    end
  end

  def install
    bin.install "stogas"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stogas --version")
  end
end
