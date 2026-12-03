class Rin < Formula
  desc "Deterministic, zero-heap embedded Lisp dialect"
  homepage "https://github.com/TappoyGK/rin"
  url "https://github.com/TappoyGK/rin/releases/download/v0.3.1/rin-macos-arm64.tar.gz"
  sha256 "13ad859edc28a23546de72f9cbc4b38edb3a65180f7063ae722d606975107ab0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "rin"
  end

  test do
    assert_equal "rin #{version}\n", shell_output("#{bin}/rin --version")
    (testpath/"hello.rin").write <<~RIN
      (import rin:io)
      (io.println "Hello, Rin!")
    RIN
    assert_equal "Hello, Rin!\n", shell_output("#{bin}/rin run #{testpath}/hello.rin")
  end
end
