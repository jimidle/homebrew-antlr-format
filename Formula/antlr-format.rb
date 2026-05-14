class AntlrFormat < Formula
  desc "Format ANTLR grammar files"
  homepage "https://github.com/jimidle/antlr-format"
  url "https://github.com/jimidle/antlr-format/releases/download/v1.0.1/antlr-format-cli-1.0.1.tar.gz"
  sha256 "d40260680e86880a3736273ea10613f677f8b54bcce88249737448342f07a444"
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
