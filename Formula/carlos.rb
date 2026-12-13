class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.58.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.58.0/carlos-darwin-arm64"
      sha256 "52f4afa95dde5b459a842ba3a59ad619b374301e0bcbdf2f3e8ffc968eb52e83"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.58.0/carlos-darwin-amd64"
      sha256 "a04bf0252e1f6a86bc9effd1996975a46a4dbc311908c52613c697f09b006a38"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.58.0/carlos-linux-arm64"
      sha256 "9ddf31d4354150020c4a8f7c4db277fa839cc3fcbdfdac0a5825aa1b220e6842"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.58.0/carlos-linux-amd64"
      sha256 "f9cdd13c1472ca7b402c96517ca22c9a464be1f2b5c761bacfbaa4e6e6d17783"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.58.0", shell_output("#{bin}/carlos version")
  end
end
