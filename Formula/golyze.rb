class Golyze < Formula
  desc "Go linter for AI agents: adopt analyzers gradually, then move them into go test"
  homepage "https://github.com/golyze/golyze"
  license "MIT"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.9/golyze_darwin_arm64.tar.gz"
      sha256 "b76b4db39bc79d85b2c2f9e5bfc98621f31c83322710e3274917af0efbcc564c"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.9/golyze_darwin_amd64.tar.gz"
      sha256 "2d3627e8d2302099907b5e103b25223f86fde91da1ffd2a929d4efdb5ad1cf5c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/golyze/golyze/releases/download/v0.0.9/golyze_linux_arm64.tar.gz"
      sha256 "f1790c4d1cf54771fb0bd59287f14df2f91bc8f25b61aee8ddc3d900f8607192"
    end
    on_intel do
      url "https://github.com/golyze/golyze/releases/download/v0.0.9/golyze_linux_amd64.tar.gz"
      sha256 "3d0fc9c2c6fa999f9d2278f53148bee6c492e3d3d5ed49b4987c36cc5cdced02"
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
    (testpath/"m.go").write <<~GO
      package m

      import "fmt"

      func F() { fmt.Printf("%d", "x") }
    GO
    assert_match "govet/printf", shell_output("#{bin}/golyze run ./...", 1)
  end
end
