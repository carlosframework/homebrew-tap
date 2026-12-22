class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.66.2"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.2/carlos-darwin-arm64"
      sha256 "f735401923a5f64cdae4df4ee5a83af19a7ce4fc0c1628ddea3d2f7e66833dfa"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.2/carlos-darwin-amd64"
      sha256 "aa8d543f29e864cccc28a050183a133d68bf75ece3bd9e889c5424f9c1668137"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.2/carlos-linux-arm64"
      sha256 "5f6873d066d90cf743cdc8814e0cb79ebd858681c162c543fc2f74a6d161c6ea"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.66.2/carlos-linux-amd64"
      sha256 "808956cb17117882b79302dcfa193b3a83961f1b1cce12a19840d785139de870"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.66.2", shell_output("#{bin}/carlos version")
  end
end
