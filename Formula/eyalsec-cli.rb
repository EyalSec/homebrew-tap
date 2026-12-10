class EyalsecCli < Formula
  desc "Read your EyalSec security events and machines from the terminal"
  homepage "https://eyalsec.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.1/eyalsec-cli_0.2.1_darwin_arm64.tar.gz"
      sha256 "7f82c6ddc8ef7307d4ed08a76eecf08f089803fda2b4ed1d9120e3ee63c8e7e2"
    end
    on_intel do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.1/eyalsec-cli_0.2.1_darwin_amd64.tar.gz"
      sha256 "83645bc944bb857785c5b59e967000b9376c287ba9c1e0f805766104ba130190"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.1/eyalsec-cli_0.2.1_linux_arm64.tar.gz"
      sha256 "33fa7fc30e050931dff6571041787e2d2ae4d5dfbe6a602e373c13fea048f43c"
    end
    on_intel do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.1/eyalsec-cli_0.2.1_linux_amd64.tar.gz"
      sha256 "92d1a165f2596c1ce29006ff8bddf18b9d88ac9886bf997c0187efcab2a34604"
    end
  end

  def install
    bin.install "eyalsec-cli"
  end

  test do
    assert_match "eyalsec-cli v#{version}", shell_output("#{bin}/eyalsec-cli version")
    ENV["EYALSEC_CONFIG"] = testpath/"config"
    output = shell_output("#{bin}/eyalsec-cli whoami 2>&1", 1)
    assert_match "no API key found", output
  end
end
