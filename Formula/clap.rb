class Clap < Formula
  desc "Audio and text embedding inference with ggml"
  homepage "https://github.com/gorse-io/clap.cpp"
  url "https://github.com/gorse-io/clap.cpp/releases/download/v0.1.1/clap-macos-arm64",
      using: :nounzip
  version "0.1.1"
  sha256 "58fd60288be2be47363505d4d565bb391a757c28ccca45c38ab600dfa3e2b06b"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    binary = Dir.children(buildpath).find { |path| path.start_with?("clap-") }
    odie "clap binary not found" if binary.nil?

    bin.install binary => "clap"
    chmod 0755, bin/"clap"
  end

  test do
    output = shell_output("#{bin}/clap --help")
    assert_match "clap.cpp", output
    assert_match "embedding", output
    assert_match "serve", output
  end
end
