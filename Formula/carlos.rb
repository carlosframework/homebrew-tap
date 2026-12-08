class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.55.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.55.0/carlos-darwin-arm64"
      sha256 "9791ddde5441e2e881ca8dc76a622401312a26028f4bcca001cf4a49f72f7a0b"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.55.0/carlos-darwin-amd64"
      sha256 "9a3373adb3c721eeb1093f1abd7b9a73149f93363b07711ca41b493de29246fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.55.0/carlos-linux-arm64"
      sha256 "1f170b6af4135a6cc2df5278fe7a02460db69fa7d01f7c4f9becc4cd5395b7bd"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.55.0/carlos-linux-amd64"
      sha256 "de7c53646a46afc2d8994aeaf15b641e64c0c39923a48107639238ed7fda6363"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.55.0", shell_output("#{bin}/carlos version")
  end
end
