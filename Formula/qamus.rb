class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.9/qamus-0.1.9-aarch64-apple-darwin.tar.gz"
      sha256 "e05bbc7754c83cb6b33cfa8aea7f8a33f8690009d3dea27ed5aaee259bde1850"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.9/qamus-0.1.9-x86_64-apple-darwin.tar.gz"
      sha256 "0e5a2cf23e0e755c2112e738ca1106f693f5d32519002f7e7f2ef71e53fd2ed7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.9/qamus-0.1.9-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c32a7588c27075d361d3c4ef0b22ddeee6b53e88feafe9fa2c60eb64d43cb41c"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.9/qamus-0.1.9-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d17ea57facb3ae9c1bfd33f774145ae49b0ecdb877678df7f2af7b174870346d"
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
