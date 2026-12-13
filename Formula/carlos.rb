class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.59.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.59.0/carlos-darwin-arm64"
      sha256 "9b9218a066516a02fd1362dbbb167fc0c0e075b9561f6286fcb4264d64ad0d49"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.59.0/carlos-darwin-amd64"
      sha256 "42db40de4a94a719436c3b04b07f57f1eb85740edca9e4631d00ec960280cc8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.59.0/carlos-linux-arm64"
      sha256 "2eb8bc60e293b2dead348bab5e1cc4a6df79c256ed2e62c6321058c7f8095414"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.59.0/carlos-linux-amd64"
      sha256 "1d73e8b7202311011194bc003536e5a339aa5765c54d488ae16386b724fdfbe7"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.59.0", shell_output("#{bin}/carlos version")
  end
end
