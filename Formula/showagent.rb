# typed: false
# frozen_string_literal: true

class Showagent < Formula
  desc "Browse, resume, branch, and convert local AI coding sessions in one TUI"
  homepage "https://github.com/aytzey/showagent"
  version "0.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.20.0/showagent_v0.20.0_darwin_arm64.tar.gz"
      sha256 "f9323eb7ff8586109df42f3c0d2de83b582e9ee805d688eb165a7a61ab28ac8c"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.20.0/showagent_v0.20.0_darwin_amd64.tar.gz"
      sha256 "69da3e01bec2f8b4749376925ed14b28d82d039f8551769d77ebc3620c8d431a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.20.0/showagent_v0.20.0_linux_arm64.tar.gz"
      sha256 "fb2de92229d0ce5cd285c44b6af5756840f77f69994792ae5074998afec7ba43"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.20.0/showagent_v0.20.0_linux_amd64.tar.gz"
      sha256 "da614ee54c64c0533455b0987b71e571f8dd975017dd6ea0bbbb9261a9c56342"
    end
  end

  def install
    bin.install "showagent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showagent --version")
  end
end
