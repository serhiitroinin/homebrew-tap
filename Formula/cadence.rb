class Cadence < Formula
  desc "Garmin Connect CLI — training readiness, sleep, HRV, body battery, activities"
  homepage "https://github.com/serhiitroinin/cadence"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/serhiitroinin/cadence/releases/download/v0.4.0/cadence-darwin-arm64.tar.gz"
      sha256 "520560738884ce746c7a320ea413c823d9d52c63f2f698eeefbb53067511b257"
    else
      url "https://github.com/serhiitroinin/cadence/releases/download/v0.4.0/cadence-darwin-x64.tar.gz"
      sha256 "899679732f67ca4312cf39c64db7283ef95ef36f5325e7f2fe9865a3fcb84369"
    end
  end

  def install
    bin.install "cadence"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cadence --version")
  end
end
