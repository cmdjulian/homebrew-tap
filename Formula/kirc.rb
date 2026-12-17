# Generated for kirc v2.3.0

class Kirc < Formula
  desc "Fast, agent-ready container image CLI and OCI / Docker registry client for Kotlin & Java 25+"
  homepage "https://github.com/cmdjulian/kirc"
  version "2.3.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.3.0/kirc-linux-arm64", :using => :nounzip
    sha256 "63010c8a2534b36b17fc6f4650b85c3c7994acc026634d7d31692756a1ca9516"

    def install
      bin.install "kirc-linux-arm64" => "kirc"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.3.0/kirc-linux-amd64", :using => :nounzip
    sha256 "a1c9ae3b8429b4aebb320f76a03e925ffd590ba9b6ee526574b3c09d5f9492df"

    def install
      bin.install "kirc-linux-amd64" => "kirc"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.3.0/kirc-darwin-arm64", :using => :nounzip
    sha256 "44f39de3a071dbdc08fc9f1eafb5c835d2a84122889ad4ecfbc12f6b1cb02ec5"

    def install
      bin.install "kirc-darwin-arm64" => "kirc"
    end
  end

  # kirc has a `version` subcommand, no --version flag
  test do
    output = shell_output("#{bin}/kirc version")
    assert_match "2.3.0", output
  end
end
