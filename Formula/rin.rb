class Rin < Formula
  desc "Deterministic, zero-heap embedded Lisp dialect"
  homepage "https://github.com/TappoyGK/rin"
  url "https://github.com/TappoyGK/rin/releases/download/v0.3.0/rin-macos-arm64.tar.gz"
  sha256 "255f0343407e3fc800117b7c4418ca6ea0595682b75a79047d5c1f604e5d89cc"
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
