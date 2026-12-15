class Jmax < Formula
  desc "Math-native language and CLI for science, data, and simulation"
  homepage "https://charlot-lang.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.1.19"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0bb4901d524c9134c07ce49c6ada4aeee3073ec9546d5ad82285ea6922790569"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "58569b1981d043cffec6c11d1bae7ff9faf841e993942438aafe746b4f35168c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a8ce9d8e8bb5aff92b2ea8db5cbd8204e4ea00a169c99e913237ed0528a97f3"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a8c75786bffcc6c300e023581589582600aaf7872e9f22a7d9065624cceb0a1"
    end
  end

  def install
    bin.install "jmax"
  end

  test do
    assert_match "jmax #{version}", shell_output("#{bin}/jmax --version")
  end
end
