class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.5/qamus-0.1.5-aarch64-apple-darwin.tar.gz"
      sha256 "b9780d11364cd96a7d4583c550e45da3bcd2821dd6e165001265784ee70da523"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.5/qamus-0.1.5-x86_64-apple-darwin.tar.gz"
      sha256 "3650abebbc8804a42f2a21a9e888b71689649c4d2a0fdfad7e95c6458188fcfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.5/qamus-0.1.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "64420896bf0aaa570b55de7ce21e64b04cd8ad52afdfaf55d1da2928ec417e86"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.5/qamus-0.1.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc876bea8bff1cacfdce84e27d5828b61b0e97713eaca60823c0f97b8f1b328e"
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
