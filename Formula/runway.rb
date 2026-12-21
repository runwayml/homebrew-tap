# typed: false
# frozen_string_literal: true

class Runway < Formula
  desc "Command-line interface for the Runway Public API"
  homepage "https://github.com/runwayml/cli"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/runwayml/cli/releases/download/v0.1.1/runway-darwin-arm64"
      sha256 "c4c5cebbefc0feebf3faf1e8abc5620141dad790408e0000c9294b2a2c3925fe"

      def install
        bin.install "runway-darwin-arm64" => "runway"
      end
    end

    on_intel do
      url "https://github.com/runwayml/cli/releases/download/v0.1.1/runway-darwin-x64"
      sha256 "8737b5a6bb82cc5ced06f3a6d58544acbbaf1dd2be32c2505e81d22a5ecbcfae"

      def install
        bin.install "runway-darwin-x64" => "runway"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/runwayml/cli/releases/download/v0.1.1/runway-linux-arm64"
      sha256 "1f9380a21da65028288f21f6574a3bd2c300a7ea2612ea43dd735ec9a5b9eef5"

      def install
        bin.install "runway-linux-arm64" => "runway"
      end
    end

    on_intel do
      url "https://github.com/runwayml/cli/releases/download/v0.1.1/runway-linux-x64"
      sha256 "6c37f2e9355107ffeea9995f734b0754d63a05c6a54fd3c876dde7660edd0d35"

      def install
        bin.install "runway-linux-x64" => "runway"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runway --version")
  end
end
