class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.62.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.62.0/carlos-darwin-arm64"
      sha256 "a97697368264367d0ef786a6664b461b06e9e6bee7a56646ebcb6aff4c9ab80a"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.62.0/carlos-darwin-amd64"
      sha256 "c5c2149d114c01c563bfba7ebf025a68e5868b21f9c00a0589a958eea3838d04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.62.0/carlos-linux-arm64"
      sha256 "ecee37efd1a875cae1104e82d1f004ef96b66769befdcc9501e74a46ad04a789"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.62.0/carlos-linux-amd64"
      sha256 "cf4443500bbe200af3c551a9ed04c3c1b2486c2096327ccdf4e409ca1a1d18bd"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.62.0", shell_output("#{bin}/carlos version")
  end
end
