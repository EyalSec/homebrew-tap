class EyalsecGuard < Formula
  include Language::Python::Virtualenv

  desc "Report or block shell commands, eval, pickle loads and connections in Python"
  homepage "https://github.com/EyalSec/eyalsec-guard"
  url "https://files.pythonhosted.org/packages/16/c4/5cbd3c95e121af9f62e6c53ba4bf4cc182607d211964e421203d78315ff3/eyalsec_guard-0.2.1.tar.gz"
  sha256 "579da534fad7b9df87f6ab525fd3075a79af30f1626b7f0dbf00ac168690f05b"
  license "MIT"

  deprecate! date: "2026-12-23", because: "is replaced by es-python: brew install eyalsec/tap/es-python"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "eyalsec-guard #{version}", shell_output("#{bin}/eyalsec-guard --version")
    (testpath/"app.py").write <<~PYTHON
      import os
      os.system("echo should-not-run")
    PYTHON
    output = shell_output("#{bin}/eyalsec-guard --block command #{testpath}/app.py 2>&1", 3)
    assert_match "blocked command: echo should-not-run", output
  end
end
