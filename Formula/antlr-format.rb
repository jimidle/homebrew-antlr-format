class AntlrFormat < Formula
  desc "Format ANTLR grammar files"
  homepage "https://github.com/jimidle/antlr-format"
  url "https://github.com/jimidle/antlr-format/releases/download/v1.0.0/antlr-format-cli-1.0.0.tar.gz"
  sha256 "2749ea24febcc9bded8cd64c785bf061707e87fb46223835a061003f4ffbfaa1"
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
