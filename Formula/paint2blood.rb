#   brew install haalp/tap/paint2blood
class Paint2blood < Formula
  desc "Ports Python, Go, TypeScript and Rust to Blood, checked against the original"
  homepage "https://paint2blood.dev"
  url "https://github.com/haalp/paint2blood/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "c6a90fa0bec3e1225d72b408cd1d29605476776f994e8bcd0bfa4a88dd276804"
  license "MIT"

  def install
    libexec.install "paint2blood", "package.blood", "src", "adapters", "skills"
    bin.install_symlink libexec/"paint2blood"
  end

  def caveats
    <<~EOS
      It needs Blood on your PATH: https://github.com/anomalyco/blood
      and the tools of the language you port from. It builds itself the first time you run it.
    EOS
  end

  test do
    assert_path_exists libexec/"package.blood"
  end
end

