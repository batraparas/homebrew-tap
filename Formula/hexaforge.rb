class Hexaforge < Formula
  desc "Audit, refactor, verify, and benchmark legacy Spring Boot APIs with Hexagonal Architecture"
  homepage "https://github.com/batraparas/hexaforge-ai"
  url "https://github.com/batraparas/hexaforge-ai/releases/download/v0.1.1/hexaforge-cli.jar"
  sha256 "8f11cd66ff48c14debd22819edd3e5034672ba5103c07bbbf9a3cdec30bbd422"
  version "0.1.1"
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
