class Fastgrep < Formula
  desc "AST-aware grep for code - search for specific syntactic elements"
  homepage "https://github.com/mmc102/fastgrep"
  url "https://github.com/mmc102/fastgrep/archive/refs/tags/v0.1.0.0.tar.gz"
  sha256 "a95efb7b508d4aac0c1760169f606c8c40e65a4b291aa7f386a0175ccdc2ba5a"
  license "BSD-3-Clause"

  depends_on "cabal-install" => :build
  depends_on "ghc" => :build

  def install
    system "cabal", "v2-update"
    system "cabal", "v2-install", "--install-method=copy", "--installdir=#{bin}"
  end

  test do
    # Create a test Python file
    (testpath/"test.py").write <<~EOS
      def hello():
          return "world"
    EOS

    # Test searching for a function definition
    output = shell_output("#{bin}/fastgrep -d hello -p #{testpath}/test.py")
    assert_match "hello", output
  end
end
