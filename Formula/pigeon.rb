class Pigeon < Formula
  desc "Email and Google Chat CLI — Gmail, Fastmail and Chat from your shell"
  homepage "https://github.com/serhiitroinin/pigeon"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/serhiitroinin/pigeon/releases/download/v0.3.1/pigeon-darwin-arm64.tar.gz"
      sha256 "6c8bb97b271c079ea63c32cbe07ef8913cc95e37eaf0b4e9852e6a7439120049"
    else
      url "https://github.com/serhiitroinin/pigeon/releases/download/v0.3.1/pigeon-darwin-x64.tar.gz"
      sha256 "bf229e40c107914782f3efc905335f2341003df5aa890b82b5407bdc762a8141"
    end
  end

  def install
    bin.install "pigeon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pigeon --version")
  end
end
