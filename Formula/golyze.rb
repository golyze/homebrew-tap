class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.11/golyze_darwin_arm64.tar.gz"
      sha256 "14af8cd88680c3bef537974008e68fc73801e28b98c8fc2247bd199a821248cc"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.11/golyze_darwin_amd64.tar.gz"
      sha256 "8885ead99026856ebc84c4e4313c5d1d4ea6b42db337ac51bcf5a0f3820c5cc8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.11/golyze_linux_arm64.tar.gz"
      sha256 "a56dfe4f79c8d6140a19ae746bd43d4831043520cdfdff69fa0765a4c467e5eb"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.11/golyze_linux_amd64.tar.gz"
      sha256 "91a3e5eeba32a32ecbaf6bff0424a2b2c4d5cf4f1dd2b095aa636be3c09937b0"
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
