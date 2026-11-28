# typed: false
# frozen_string_literal: true

class Showagent < Formula
  desc "Browse, resume, branch, and convert local AI coding sessions in one TUI"
  homepage "https://github.com/aytzey/showagent"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.17.0/showagent_v0.17.0_darwin_arm64.tar.gz"
      sha256 "54129077f5ca9d2344b6e6cf2e1a52216a2f588b2ab2875ce65b4896fc7e8323"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.17.0/showagent_v0.17.0_darwin_amd64.tar.gz"
      sha256 "5c3dec06e4d4e1aebf1be3a77ad5538e4aed2709d20f6d1c1584abae7e5def97"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.17.0/showagent_v0.17.0_linux_arm64.tar.gz"
      sha256 "991868b9c294bb4b77328de1618295bc217b6ee5b5acf88a4205148eca1cdc73"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.17.0/showagent_v0.17.0_linux_amd64.tar.gz"
      sha256 "50dff2fe95c45c4d58f5f3f8c6f2dce1a63d328dfd814658cecb47255d9828e7"
    end
  end

  def install
    bin.install "showagent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showagent --version")
  end
end
