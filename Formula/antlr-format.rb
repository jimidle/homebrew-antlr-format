class AntlrFormat < Formula
  desc "Format ANTLR grammar files"
  homepage "https://github.com/jimidle/antlr-format"
  url "https://github.com/jimidle/antlr-format/releases/download/v1.0.2/antlr-format-cli-1.0.2.tar.gz"
  sha256 "03fdf17f2ba7edb2f68e710695a145096394fc475de71bbefa5c1b2346fa5335"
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
