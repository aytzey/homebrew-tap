# typed: false
# frozen_string_literal: true

class Showagent < Formula
  desc "Browse, resume, branch, and convert local AI coding sessions in one TUI"
  homepage "https://github.com/aytzey/showagent"
  version "0.19.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.19.0/showagent_v0.19.0_darwin_arm64.tar.gz"
      sha256 "d0d441d2341e88da2bf0128cc8d93fb91ea416f84dfb828ec09badad76fc55a8"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.19.0/showagent_v0.19.0_darwin_amd64.tar.gz"
      sha256 "2f5b35e57c1aba6d638818fd98ca9587f135a16c2b4ff6a511758fb4becf7623"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.19.0/showagent_v0.19.0_linux_arm64.tar.gz"
      sha256 "685c3c5369e8db6bcab035ef1cb9a703145231aada6cdfcb1f2ef8c48e497b12"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.19.0/showagent_v0.19.0_linux_amd64.tar.gz"
      sha256 "de4b551e9c24861a4701ba0d4954a3bec46bd9b04f2354d103011c33cac02617"
    end
  end

  def install
    bin.install "showagent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showagent --version")
  end
end
