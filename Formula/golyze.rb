class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.14/golyze_darwin_arm64.tar.gz"
      sha256 "e9faef551db6fc731a4ef2d8f3bf0297753516e0cb499320cac7f6de4565dc28"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.14/golyze_darwin_amd64.tar.gz"
      sha256 "b5404df95c0fb12f78591e7376595f199410fb7d39e4a3bc25820b5a7021089c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.14/golyze_linux_arm64.tar.gz"
      sha256 "36f59598b33a0528ff3ab920ee670be0a40f54509a63dd003b5d3ccb456bbe32"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.14/golyze_linux_amd64.tar.gz"
      sha256 "df036c319cfec5c01f58361e77da9b0c41808c1a0f8b515fe52c41d7084dfcda"
    end
  end

  def install
    bin.install "golyze"
    doc.install "third-party-licenses.md"
  end

  def caveats
    <<~EOS
      golyze needs the go command, which this formula does not install.
    EOS
  end

  test do
    assert_equal "golyze v#{version}", shell_output("#{bin}/golyze version").strip
    (testpath/"go.mod").write "module example.com/m\n\ngo 1.25\n"
    # Named here, so that the test does not depend on what the default preset holds.
    (testpath/".golyze.yaml").write "rules:\n  govet/printf: error\n"
    (testpath/"m.go").write <<~GO
      package m

      import "fmt"

      func F() { fmt.Printf("%d", "x") }
    GO
    assert_match "govet/printf", shell_output("#{bin}/golyze run ./...", 1)
  end
end
