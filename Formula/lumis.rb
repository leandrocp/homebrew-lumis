class Lumis < Formula
  desc "Syntax highlighter powered by Tree-sitter and Neovim themes"
  homepage "https://lumis.sh"
  version "0.8.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.13/lumis-aarch64-apple-darwin.tar.gz"
      sha256 "68c5238c32443705eedbe69686b177a35625be7c5b66126d70f12224a340b037"
    else
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.13/lumis-x86_64-apple-darwin.tar.gz"
      sha256 "67eb75dc307ff63e79b97e38f067e88370b6c0f088d8a9d7fd55e37d46e011fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.13/lumis-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f942638273a6806903a3b4ce99a3e5a5d09f52fe048fe776b645b434a2f7515"
    else
      url "https://github.com/leandrocp/lumis/releases/download/cargo-lumis-cli/v0.8.13/lumis-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48b5742e151937ac1ca0fcdb54d68aec6fcd22eab329f31d93ab528050545614"
    end
  end

  def install
    bin.install "lumis"
  end

  test do
    assert_match "lumis-cli #{version}", shell_output("#{bin}/lumis --version")
  end
end
