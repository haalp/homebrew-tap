#   brew install haalp/tap/paint2blood
class Paint2blood < Formula
  desc "Ports Python, Go, TypeScript and Rust to Blood, checked against the original"
  homepage "https://paint2blood.dev"
  url "https://github.com/haalp/paint2blood/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "5a2fe75fdb299520d7b6398d9499d404376475b4c118408da108e1a84feae0b9"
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

