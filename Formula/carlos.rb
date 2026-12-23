class Carlos < Formula
  desc "CARLOS platform binary: edge, host agent, and operator CLI"
  homepage "https://github.com/carlosframework/releases"
  version "0.69.0"

  # carlosframework/platform (where carlos is built) is private, so this
  # formula fetches a pre-built binary from carlosframework/releases
  # instead of building from source. See that repo's README for why.
  on_macos do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.69.0/carlos-darwin-arm64"
      sha256 "0acc72f111d03491feaf93a428d146d186bb061e869864d4a6c9d72a4e5a193f"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.69.0/carlos-darwin-amd64"
      sha256 "f441d3775c8fdf6882c53b56a8738f15e13d5bca35337274faecc5826b7d8aa6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/carlosframework/releases/releases/download/v0.69.0/carlos-linux-arm64"
      sha256 "c808de3467678f20ad0487841a34510a8e595a01031a035c0fcd38b95ea48594"
    end
    on_intel do
      url "https://github.com/carlosframework/releases/releases/download/v0.69.0/carlos-linux-amd64"
      sha256 "76b1b6d93a51e93d744b68f3260ddf3831741df19e968b5b8da5f826509284b6"
    end
  end

  def install
    binary = Dir["carlos-*"].first
    bin.install binary => "carlos"
    chmod 0755, bin/"carlos"
  end

  test do
    assert_match "carlos v0.69.0", shell_output("#{bin}/carlos version")
  end
end
