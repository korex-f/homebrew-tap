class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.7/qamus-0.1.7-aarch64-apple-darwin.tar.gz"
      sha256 "13c1cce8bae37b86607e531ea764e08f5ab76bffb5c856775498f5157d661d34"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.7/qamus-0.1.7-x86_64-apple-darwin.tar.gz"
      sha256 "8e6b113cb6d2688c43021f64f040ac224e92e678df850fd14b1259c28c9511bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.7/qamus-0.1.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "061d3c7ab818a13bdb112d3896b484a70b5e0f53799a975c913951dcdac6172b"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.7/qamus-0.1.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7eace2bc0f6234bd8d80c89420a738a58a0f6a0de0d628a8fb08e204ae2e70e8"
    end
  end

  def install
    bin.install "qamus"
    bash_completion.install "completions/qamus.bash" => "qamus"
    zsh_completion.install "completions/_qamus"
    fish_completion.install "completions/qamus.fish"
    man1.install "man/qamus.1"
    doc.install "README.md"
  end

  def caveats
    <<~EOS
      qamus needs its offline dictionary data (about 59 MB download):
        qamus data install en-fr
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qamus --version")
    assert_match "qamus", shell_output("#{bin}/qamus completions bash")
  end
end
