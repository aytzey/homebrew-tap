# typed: false
# frozen_string_literal: true

class Showagent < Formula
  desc "Browse, resume, branch, and convert local AI coding sessions in one TUI"
  homepage "https://github.com/aytzey/showagent"
  version "0.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.18.0/showagent_v0.18.0_darwin_arm64.tar.gz"
      sha256 "f3e277421c62f13a961131184a4e2e8f2dc800109eb3186395992b125256b5ff"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.18.0/showagent_v0.18.0_darwin_amd64.tar.gz"
      sha256 "ff901d133ae2ba3ff2ffc5a280bdfd835ca46c4aab9ea5c7dc2badb43034b8a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/aytzey/showagent/releases/download/v0.18.0/showagent_v0.18.0_linux_arm64.tar.gz"
      sha256 "37950af46330bd258e80ba67080c6961c6a6d751926d00cc88de0fd5bf8f8496"
    else
      url "https://github.com/aytzey/showagent/releases/download/v0.18.0/showagent_v0.18.0_linux_amd64.tar.gz"
      sha256 "eb7b31f9a06add117593a8f6bede5b972eac380b6c9f025979c6a63dd2848dcf"
    end
  end

  def install
    bin.install "showagent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/showagent --version")
  end
end
