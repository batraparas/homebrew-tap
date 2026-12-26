class Hexaforge < Formula
  desc "Audit, refactor, verify, and benchmark legacy Spring Boot APIs with Hexagonal Architecture"
  homepage "https://github.com/batraparas/hexaforge-ai"
  url "https://github.com/batraparas/hexaforge-ai/releases/download/v0.2.1/hexaforge-cli.jar"
  sha256 "7f9a0644b6673afb93ce5a23c01fe7ae6574eb1a1706a7b5ad6b3f4a2830e131"
  version "0.2.1"
  license "Apache-2.0"

  depends_on "openjdk@21"

  def install
    libexec.install "hexaforge-cli.jar"
    (bin/"hexaforge").write <<~EOS
      #!/usr/bin/env bash
      exec "#{Formula["openjdk@21"].opt_bin}/java" -jar "#{libexec}/hexaforge-cli.jar" "$@"
    EOS
  end

  test do
    assert_match "hexaforge", shell_output("#{bin}/hexaforge --help")
  end
end
