class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.13/golyze_darwin_arm64.tar.gz"
      sha256 "469497bfe4764b4a1d1b71b61a8a326d3400b0887940e24ebb7dfaa03644ff13"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.13/golyze_darwin_amd64.tar.gz"
      sha256 "98381a709606475955bd388ac0b4ea2cc5565ee84d5d267164baa4947ec1df68"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.13/golyze_linux_arm64.tar.gz"
      sha256 "a162229b44eb39fa6f5529759156b521b4f78288e51a5a1a0b738903c2a0ff53"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.13/golyze_linux_amd64.tar.gz"
      sha256 "d9beaf9cabca70e3ff6dc0f364c747cba4f04197c86a4d8f9d336c23e739b03c"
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
