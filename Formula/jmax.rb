class Jmax < Formula
  desc "Math-native language and CLI for science, data, and simulation"
  homepage "https://charlot-lang.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.1.27"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "7fd72dfd225309e955a9f007f1583a3deb6282cfac1cf99745c18c817351ad91"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "e195af8b4de39f382be82269f09d807a038c9689c18f50e40982e2d03bc0c1b9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b496217d67865db4eacda10349ee0669d89823bcabf7317d0cc407ab0b3e0cf"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cbefd6433d39e61debb974f42dedd8dff741c2e83a6ddc58fee3449ccf6d3b4d"
    end
  end

  def install
    bin.install "jmax"
  end

  test do
    assert_match "jmax #{version}", shell_output("#{bin}/jmax --version")
  end
end
