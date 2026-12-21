# typed: false
# frozen_string_literal: true

class Showagent < Formula
  desc "Browse, resume, branch, and convert local AI coding sessions in one TUI"
  homepage "https://github.com/aytzey/showagent"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.21.0/showagent_v0.21.0_darwin_arm64.tar.gz"
      sha256 "37abbec1afd8820290f6e063f1b62d6a85dc825c94019afaedafadd619f8b426"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.21.0/showagent_v0.21.0_darwin_amd64.tar.gz"
      sha256 "3c6bb1acebd5d9395799f1577ceed80d89be3f1dfda1e781ababa70af312577d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.21.0/showagent_v0.21.0_linux_arm64.tar.gz"
      sha256 "614d468233a1a23ab737a9b7ac74000f42007dfe0d73db4ef6af8174492441dc"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.21.0/showagent_v0.21.0_linux_amd64.tar.gz"
      sha256 "130f45018a3cb9fa34a46747a54b8fdc911049168002c2fecf7b8e97cea08dfe"
    end
  end

  def install
    bin.install "showagent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showagent --version")
  end
end
