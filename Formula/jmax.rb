class Jmax < Formula
  desc "Math-native language and CLI for science, data, and simulation"
  homepage "https://charlot-lang.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.1.14"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "38cb945a2e7461e1201eee21a0fe126377dbf772eccd724f4b949b8382b89878"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9b5b7c70e72ce4a42db4c6468f64d687b0275528c196cbbfad27bc8cf4f066c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ca87041703cf09b77f91d2dcd0561fa00489cd6fea670d68cc472a6939b8495"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb6752afd44c0d16414af03ad96ab978a6888934298625bc9d088d3060724972"
    end
  end

  def install
    bin.install "jmax"
  end

  test do
    assert_match "jmax #{version}", shell_output("#{bin}/jmax --version")
  end
end
