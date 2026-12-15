class Jmax < Formula
  desc "Math-native language and CLI for science, data, and simulation"
  homepage "https://charlot-lang.dev"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.1.6"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "726ebac136856cd47c0b054d1b55c7e5510b7d0b78f34c14813b5efa13711d1f"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "828f7ed6052fd8f38231fb4f8ee90a7accba1d4a926f9f6ca12704c2881b5b9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d00bad27b0a507cbc61ec2c14efd771f4f0b22c9794d9197d0471034f9fa9b07"
    else
      url "https://github.com/openIE-dev/jmax/releases/download/v#{version}/jmax-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f60cad17199b951d9771ed86cab6a86a27fbd21497d3c4c86f6cdde3837c727"
    end
  end

  def install
    bin.install "jmax"
  end

  test do
    assert_match "jmax #{version}", shell_output("#{bin}/jmax --version")
  end
end
