class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.44.3"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.3/carlos-darwin-arm64"
      sha256 "4dec2741d5e26c22bd879ffafd6d1f8898d37d9a6c286cebad1062c35f7cf6fe"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.3/carlos-darwin-amd64"
      sha256 "9b96dce591b5ce967a68846ee7e6ebcea4e49a952deb27f67456938a49f9dd0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.3/carlos-linux-arm64"
      sha256 "49bbf4a22dbe89e7fcfc7ed83118ce207a2100e0a1e13cb4fb3277fe5cedbe3a"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.44.3/carlos-linux-amd64"
      sha256 "365f47e6789e3017f4030c302897e1c110ca851f06c6187c180d99067a820b35"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.44.3", shell_output("#{bin}/carlos version")
  end
end
