class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.4/qamus-0.1.4-aarch64-apple-darwin.tar.gz"
      sha256 "912d589aba1d09e67ea7ff18b2b1ed00dc1ebecc7fa349b34498277907c441c8"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.4/qamus-0.1.4-x86_64-apple-darwin.tar.gz"
      sha256 "b7bf6de00c09e68da6d318065280de41b63276197b3b490b9c568a4255d1ef1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.4/qamus-0.1.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f795a07ada2bb8f19f228ba6f39de343883cd663e6dbbef36b6b18654b60772"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.4/qamus-0.1.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9277a858ae6ea453c2fda9ed451508ca9c2ea5490b596903b2cc0afd216f1479"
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
