class EsPython < Formula
  desc "EyalSec es-python: RASP and IAST for Python"
  homepage "https://eyalsec.com"
  url "https://eyalsec.com/repo/shim/es-python"
  version "1.0.0"
  sha256 "45b25ea4224aa2f09fbaa60094e58b6b3a12becadc1aa02e0c9659a0de710586"
  license :cannot_represent

  depends_on :linux

  def install
    bin.install "es-python"
  end

  def caveats
    <<~EOS
      The first es-python run installs es-python for your user and connects this
      computer to a new EyalSec account. Then:
        es-python --conf default app.py
        es-python web
    EOS
  end

  test do
    assert_predicate bin/"es-python", :executable?
  end
end
