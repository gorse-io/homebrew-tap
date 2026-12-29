class Goat < Formula
  desc "Go assembly transpiler for C programming language"
  homepage "https://github.com/gorse-io/goat"
  url "https://github.com/gorse-io/goat/archive/refs/tags/v0.2.4.tar.gz"
  sha256 "3972628ba8745fc4668f6982a05cf325d32ea4916a3129e3c8b82bb775554b16"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on "binutils"
  depends_on "llvm"
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")

    libexec.install bin/"goat"
    (bin/"goat").write_env_script libexec/"goat", {
      CLANG: Formula["llvm"].opt_bin/"clang",
      OBJDUMP: Formula["binutils"].opt_bin/"objdump",
    }
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/goat --help")
  end
end
