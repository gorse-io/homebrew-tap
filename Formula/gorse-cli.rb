class GorseCli < Formula
  desc "Command-line tool for Gorse cluster management"
  homepage "https://github.com/gorse-io/cli"
  url "https://github.com/gorse-io/cli/releases/download/v0.5.12/gorse-cli_darwin_arm64",
      using: :nounzip
  version "0.5.12"
  sha256 "23666cbca992758b8a0c1e4e85864f5c77381db77811acb37a6f23dd6ac6cb43"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    binary = Dir.children(buildpath).find { |path| path.start_with?("gorse-cli_") }
    odie "gorse-cli binary not found" if binary.nil?

    bin.install binary => "gorse-cli"
    chmod 0755, bin/"gorse-cli"
  end

  test do
    output = shell_output("#{bin}/gorse-cli --version")
    assert_match "Version:", output
    assert_match version.to_s, output
  end
end
