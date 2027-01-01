class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.79.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.79.0/carlos-darwin-arm64"
      sha256 "f01321b840f85854bf0a06f0b3ce626b70a6852f1195fcb5ac0a3cdaec72ebfa"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.79.0/carlos-darwin-amd64"
      sha256 "a474a7d0cbbe48bf19a51cca4e79cc423b590f1078e5fb6cc7758cc530e33ab3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.79.0/carlos-linux-arm64"
      sha256 "1d1fe2af500d8c040c4079ca7dbd50d62d7756087422de247eedd73aafda9430"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.79.0/carlos-linux-amd64"
      sha256 "5b0b71031ee0d8a860be1e7bc49f4549299543c461376d63d10a774f6c54f85f"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.79.0", shell_output("#{bin}/carlos version")
  end
end
