class AntlrFormat < Formula
  desc "Format ANTLR grammar files"
  homepage "https://github.com/jimidle/antlr-format"
  url "https://github.com/jimidle/antlr-format/releases/download/v1.0.3/antlr-format-cli-1.0.3.tar.gz"
  sha256 "6f89516929734c51d355006b28f4369ee4844c64535690361666bc2fd5fe2938"
  license "Apache-2.0"
  depends_on "openjdk@21"

  def install
    libexec.install "bin", "lib"
    bash_completion.install "completions/antlr-format.bash" => "antlr-format"
    zsh_completion.install "completions/_antlr-format"
    fish_completion.install "completions/antlr-format.fish"
    (bin/"antlr-format").write_env_script libexec/"bin/antlr-format", Language::Java.overridable_java_home_env
  end

  test do
    (testpath/"Demo.g4").write <<~EOS
      grammar Demo;
      a:'a';
    EOS

    output = shell_output("#{bin}/antlr-format #{testpath}/Demo.g4")
    assert_match "grammar Demo;", output
  end
end
