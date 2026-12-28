class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.10/golyze_darwin_arm64.tar.gz"
      sha256 "1d457461e7b5ae2df133701c92659a7ba5806810150d07c7a9af0d9f8ed8eb12"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.10/golyze_darwin_amd64.tar.gz"
      sha256 "4f5d1b46f76ef4202a097271cebbbde454007569525a33b91847c291d082507d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.10/golyze_linux_arm64.tar.gz"
      sha256 "63755d30b6617aad7af8d2fa8a48d233b8748d467683a8f4d799d9ec1296d307"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.10/golyze_linux_amd64.tar.gz"
      sha256 "7b5ceaef03724f40fb2556a967428fac7f2d89ed2a52bd22547081dd5d519768"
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
