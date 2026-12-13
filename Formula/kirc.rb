# Generated with JReleaser 1.18.0 at 2026-12-13T22:44:07.7151468Z

class Kirc < Formula
  desc "Fast, agent-ready container image CLI and OCI / Docker registry client for Kotlin & Java 25+"
  homepage "https://github.com/cmdjulian/kirc"
  version "2.1.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.0/kirc-linux-arm64", :using => :nounzip
    sha256 "c2d65664a8c8afc9b2412b751bab44a0e41fe8acabb81419f972564718162da8"

    def install
      bin.install "kirc-linux-arm64" => "kirc"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.0/kirc-linux-amd64", :using => :nounzip
    sha256 "0e487081bdac026ed99d0ea5f31cc1454dd736b64c1d6e942a179351960afa10"

    def install
      bin.install "kirc-linux-amd64" => "kirc"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.0/kirc-darwin-arm64", :using => :nounzip
    sha256 "1062d3062df36c9cbf94e962dfeb4f11027b74b1a202aa5d3f011b7d0db32205"

    def install
      bin.install "kirc-darwin-arm64" => "kirc"
    end
  end


  # kirc has a `version` subcommand, no --version flag (JReleaser 1.18.0's flat-binary template, otherwise unchanged)
  test do
    output = shell_output("#{bin}/kirc version")
    assert_match "2.1.0", output
  end
end
