class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.61.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.0/carlos-darwin-arm64"
      sha256 "a4b6ce986f5db4066ab621231a7bb1eb69d3b78334f6d61b2522720231b2cec0"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.0/carlos-darwin-amd64"
      sha256 "6b633c183449f4ced69384b08baeda96636b65d87567eaf87c3ea8188793d94e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.0/carlos-linux-arm64"
      sha256 "e3b336097e19d358f2323176294e3b5a896e294064f9494f3d701aa506ff4d5e"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.61.0/carlos-linux-amd64"
      sha256 "19b31fe2f498ce43d14a950f20a924519d7358b9307297eda24da913d8db93c6"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.61.0", shell_output("#{bin}/carlos version")
  end
end
