class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.51.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.51.0/carlos-darwin-arm64"
      sha256 "ac21cf9fd37260f9a2e1645bb725d9153f752d9afdf782d45d1ab9b394177391"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.51.0/carlos-darwin-amd64"
      sha256 "03dbc069723f95ae98f94b15ffd78b341b37f78210d37a6f937fa18903a5f6b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.51.0/carlos-linux-arm64"
      sha256 "44b7757d5de3eec1fa84a69708fd1f01567dfadabeab1070acb96323bcc9eb5e"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.51.0/carlos-linux-amd64"
      sha256 "3d9cbec955ba059f3c159783d182ba53bdbf357ba8165b600d1523036de92eac"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.51.0", shell_output("#{bin}/carlos version")
  end
end
