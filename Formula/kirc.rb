# Generated with JReleaser 1.18.0 at 2026-12-14T14:22:18.540815698Z

class Kirc < Formula
  desc "Fast, agent-ready container image CLI and OCI / Docker registry client for Kotlin & Java 25+"
  homepage "https://github.com/cmdjulian/kirc"
  version "2.1.5"
  license "MIT"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.5/kirc-linux-arm64", :using => :nounzip
    sha256 "750aa0d22077f0dd18709dff9c21484b6d25861686b5830aa65ffd98d9151480"

    def install
      bin.install "kirc-linux-arm64" => "kirc"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.5/kirc-linux-amd64", :using => :nounzip
    sha256 "27e5613d2175942ab5b875115e5ad9e9feab828019cd5d4e9513bf25d8c610c6"

    def install
      bin.install "kirc-linux-amd64" => "kirc"
    end
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cmdjulian/kirc/releases/download/v2.1.5/kirc-darwin-arm64", :using => :nounzip
    sha256 "a33abbf007f5fb15c849a5f44f172265883a60ea0ce28ba35a30f48480068702"

    def install
      bin.install "kirc-darwin-arm64" => "kirc"
    end
  end


  # kirc has a `version` subcommand, no --version flag (JReleaser 1.18.0's flat-binary template, otherwise unchanged)
  test do
    output = shell_output("#{bin}/kirc version")
    assert_match "2.1.5", output
  end
end
