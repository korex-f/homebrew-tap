class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.6/qamus-0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "294db43744447fa2d4977b59cb63685c1be77377a0a239b436926439ce866559"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.6/qamus-0.1.6-x86_64-apple-darwin.tar.gz"
      sha256 "0ac310351ace0c24cfcf8bb4c17b8a93e0c2d3875e1e735fa4488ec675f5341a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.6/qamus-0.1.6-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e7b9d5f42d81db76458b13aa035c33c93146d3527ac09884a1c3320b46587d3"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.6/qamus-0.1.6-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5746515a5967c5b57a32f6bdcd2689665f1fb0a2633bd8c4b110dce128cb648b"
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
