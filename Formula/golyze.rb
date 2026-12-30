class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.12/golyze_darwin_arm64.tar.gz"
      sha256 "cd9e9dc08f438321f8e481d572d84f58c29353c5d4f203e1f497c9b16242998d"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.12/golyze_darwin_amd64.tar.gz"
      sha256 "a4fff69ef99056588bc738778c796a7e888c35d9a7f010c65dfc511410a95f26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.12/golyze_linux_arm64.tar.gz"
      sha256 "3ce17969a4befed0a3e6ee7858bc815272f1a2ca8484371eb51fa881f95f3a4a"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.12/golyze_linux_amd64.tar.gz"
      sha256 "d5d68185da3cd4b7c16a738acb1a157e2ea7c39e803bba9bd78d085ba77df481"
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
