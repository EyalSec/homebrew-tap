class EyalsecCli < Formula
  desc "Read your EyalSec security events and machines from the terminal"
  homepage "https://eyalsec.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.0/eyalsec-cli_0.2.0_darwin_arm64.tar.gz"
      sha256 "61e41253562d59c4f05e8f1d71c2bbd87bd880afc3cc529ab2896af8f7279d22"
    end
    on_intel do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.0/eyalsec-cli_0.2.0_darwin_amd64.tar.gz"
      sha256 "48e48c843ca2d0e5a908dd6a756036553cd864ac95034f4d142c0328db3c4262"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.0/eyalsec-cli_0.2.0_linux_arm64.tar.gz"
      sha256 "faf979413061a2d3a52fd11680b404ed846549fcc31f1bee99930424bab3b6bf"
    end
    on_intel do
      url "https://github.com/EyalSec/eyalsec-cli/releases/download/v0.2.0/eyalsec-cli_0.2.0_linux_amd64.tar.gz"
      sha256 "a5039050d2b8340d82c265e341100b9c66ef76fb812e8f59aaa34e30d8e762d8"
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
