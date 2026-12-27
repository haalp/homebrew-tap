#   brew install haalp/tap/paint2blood
class Paint2blood < Formula
  desc "Ports Python, Go, TypeScript and Rust to Blood, checked against the original"
  homepage "https://paint2blood.dev"
  url "https://github.com/haalp/paint2blood/archive/refs/tags/v0.2.2.tar.gz"
  sha256 "c49aaf91af1760d77cc271d750563e5c9276f4effb73d2f2330bf24c9c5d660d"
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

