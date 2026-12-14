# Generated with JReleaser 1.18.0 at 2026-12-14T00:54:01.124263308Z

class Kirc < Formula
  desc "Fast, agent-ready container image CLI and OCI / Docker registry client for Kotlin & Java 25+"
  homepage "https://github.com/cmdjulian/kirc"
  version "2.1.1"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.1/kirc-linux-arm64", :using => :nounzip
    sha256 "54b48ba7d0fbf14f4bfc507522706faba0d3d5157cd034bf44c485bd73b2dfb2"

    def install
      bin.install "kirc-linux-arm64" => "kirc"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.1/kirc-linux-amd64", :using => :nounzip
    sha256 "19023e5dcf0bcd7a793f5565ecf0c8dff09ce837698a8c43ee102b30ef255a44"

    def install
      bin.install "kirc-linux-amd64" => "kirc"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.1/kirc-darwin-arm64", :using => :nounzip
    sha256 "c1c79fad7fe0f83d5eee4efc40986ddd73e1dbd50eef951890a9b1f54f086523"

    def install
      bin.install "kirc-darwin-arm64" => "kirc"
    end
  end


  # kirc has a `version` subcommand, no --version flag (JReleaser 1.18.0's flat-binary template, otherwise unchanged)
  test do
    output = shell_output("#{bin}/kirc version")
    assert_match "2.1.1", output
  end
end
