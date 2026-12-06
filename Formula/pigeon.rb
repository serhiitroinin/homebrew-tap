class Pigeon < Formula
  desc "Email and Google Chat CLI — Gmail, Fastmail and Chat from your shell"
  homepage "https://github.com/serhiitroinin/pigeon"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/serhiitroinin/pigeon/releases/download/v0.3.0/pigeon-darwin-arm64.tar.gz"
      sha256 "65b621f0a2228cdab7501ffeeb209335a01b9f75c2da35e2ab8dba96adb470f0"
    else
      url "https://github.com/serhiitroinin/pigeon/releases/download/v0.3.0/pigeon-darwin-x64.tar.gz"
      sha256 "c43f93fe8f0a0aba6fb06b84f8bb00bbc9310b1bf9b47e8d618c0ce4034eb95f"
    end
  end

  def install
    bin.install "pigeon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pigeon --version")
  end
end
