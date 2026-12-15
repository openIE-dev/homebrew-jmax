class Jmax < Formula
  desc "Math-native language and CLI for science, data, and simulation"
  homepage "https://charlot-lang.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.1.20"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8aaecc732e0e6847b51e014e2c72f457788415d8c1d32f9b76f3d3645da24d93"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "5db364d0e18d5b9b0738ab04b03b77d412dc36d8bf273c3ca8cea4b2324a4ed1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e07587513b182d8f02c8dfd6c212716c0fb7622f1483419d9c4ad3ac0f59803"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e86d69ab38974a1f3b6bb8d87a1257d5c222efdd392158cd640da8cd5acaf566"
    end
  end

  def install
    bin.install "jmax"
  end

  test do
    assert_match "jmax #{version}", shell_output("#{bin}/jmax --version")
  end
end
