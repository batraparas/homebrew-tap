class Hexaforge < Formula
  desc "Audit, refactor, verify, and benchmark legacy Spring Boot APIs with Hexagonal Architecture"
  homepage "https://github.com/batraparas/hexaforge-ai"
  url "https://github.com/batraparas/hexaforge-ai/releases/download/v0.2.0/hexaforge-cli.jar"
  sha256 "aa3622d14d4223d307e5b77122f21011ed8fd3ff4142fea59bbd6c7ea53df516"
  version "0.2.0"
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
