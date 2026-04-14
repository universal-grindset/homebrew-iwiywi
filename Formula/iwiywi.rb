class Iwiywi < Formula
  desc "It Works If You Work It — daily AA readings in your terminal"
  homepage "https://github.com/universal-grindset/iwiywi"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/universal-grindset/iwiywi/releases/download/v#{version}/iwiywi-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "bb5bf12a2336a1f74cfcc3b36031ca7c13ba0a4305bbe909fc7e9c898fb5f345"
    end
  end

  def install
    bin.install "iwiywi"
  end

  test do
    assert_match "iwiywi", shell_output("#{bin}/iwiywi --help")
  end
end
