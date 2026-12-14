# Generated with JReleaser 1.18.0 at 2026-12-14T13:24:14.278612313Z

class Kirc < Formula
  desc "Fast, agent-ready container image CLI and OCI / Docker registry client for Kotlin & Java 25+"
  homepage "https://github.com/cmdjulian/kirc"
  version "2.1.4"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.4/kirc-linux-arm64", :using => :nounzip
    sha256 "0c0a1d74c028eea0691923e90dec4366d36b2cfc61fd697dea7838e2eecfd771"

    def install
      bin.install "kirc-linux-arm64" => "kirc"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.4/kirc-linux-amd64", :using => :nounzip
    sha256 "0e9851c84418b0c012999f2efc18578a4b1f404fd3e05523253b3da9b93290bc"

    def install
      bin.install "kirc-linux-amd64" => "kirc"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.4/kirc-darwin-arm64", :using => :nounzip
    sha256 "4c18cc8af61ed314e59997591fefd21317798942af8ca0ab65e8dba5860e18c1"

    def install
      bin.install "kirc-darwin-arm64" => "kirc"
    end
  end


  # kirc has a `version` subcommand, no --version flag (JReleaser 1.18.0's flat-binary template, otherwise unchanged)
  test do
    output = shell_output("#{bin}/kirc version")
    assert_match "2.1.4", output
  end
end
