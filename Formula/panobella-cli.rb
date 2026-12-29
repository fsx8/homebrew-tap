class PanobellaCli < Formula
  desc "Panorama stitcher for the command-line"
  homepage "https://panobella.com"
  version "0.1.0" # Homebrew would read 64 from "arm64"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/fsx8/panobella/releases/download/v0.1.0/panobella-cli-0.1.0-macos-arm64.tar.gz"
      sha256 "d809a6ac3699354ea41e5729bffaa3cfa1d4e96034a6bb7c9999c55a13890643"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fsx8/panobella/releases/download/v0.1.0/panobella-cli-0.1.0-linux-arm64.tar.gz"
      sha256 "9fb7ba05e65984897e1d9cd86ec77089f214fd8fb24fd14484e652b685bb7199"
    end
    on_intel do
      url "https://github.com/fsx8/panobella/releases/download/v0.1.0/panobella-cli-0.1.0-linux-x86_64.tar.gz"
      sha256 "ca4b8df7b1849fe4ee32d3a3978bc516e502a8d3f023ad624e3d70b9f337eaf6"
    end
  end

  def install
    bin.install "panobella-cli"
    prefix.install "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_match "stitch", shell_output("#{bin}/panobella-cli --help")
    assert_match version.to_s, shell_output("#{bin}/panobella-cli --version")
  end
end
