class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.15/golyze_darwin_arm64.tar.gz"
      sha256 "9416d371c8971d4aacaee291433bc2e7e0653828a6b47b04de94d2a25b3b78e5"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.15/golyze_darwin_amd64.tar.gz"
      sha256 "2a3e9a2afc4252b57ac4a35e6f70491f76581b9da048230a07e2912cd9ef253d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.15/golyze_linux_arm64.tar.gz"
      sha256 "15ad01a2d3c7dfe26fb01e2b8e130b78c432a504c7952d08db41102af7ea55e5"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.15/golyze_linux_amd64.tar.gz"
      sha256 "ba3f48ffa36aecd314eded762c2346eea9dab96e2d729493309543d6961ad08a"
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
