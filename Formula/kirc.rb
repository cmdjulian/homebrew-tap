# Generated with JReleaser 1.18.0 at 2026-12-15T17:22:48.225364816Z

class Kirc < Formula
  desc "Fast, agent-ready container image CLI and OCI / Docker registry client for Kotlin & Java 25+"
  homepage "https://github.com/cmdjulian/kirc"
  version "2.2.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.2.0/kirc-linux-arm64", :using => :nounzip
    sha256 "17c6c85ad99714c1ca7901cd5316ccfe01b20b84974fc951097ee5bafd470137"

    def install
      bin.install "kirc-linux-arm64" => "kirc"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.2.0/kirc-linux-amd64", :using => :nounzip
    sha256 "6090160623c66fda8ac3e84b9e32a009437d641d7e21a4f60f9216e82cee352b"

    def install
      bin.install "kirc-linux-amd64" => "kirc"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.2.0/kirc-darwin-arm64", :using => :nounzip
    sha256 "f2ae402cda37c5b13314e380962300925739a29cd4b62b6f5a16a729a1371360"

    def install
      bin.install "kirc-darwin-arm64" => "kirc"
    end
  end


  # kirc has a `version` subcommand, no --version flag (JReleaser 1.18.0's flat-binary template, otherwise unchanged)
  test do
    output = shell_output("#{bin}/kirc version")
    assert_match "2.2.0", output
  end
end
