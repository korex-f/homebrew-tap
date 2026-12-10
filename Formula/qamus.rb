class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.8/qamus-0.1.8-aarch64-apple-darwin.tar.gz"
      sha256 "792a2e4a73f862cbffc2d93a88198303cff19be8e606a790859827d6563736c2"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.8/qamus-0.1.8-x86_64-apple-darwin.tar.gz"
      sha256 "ec3b1e55f7aff21f4141837fcd7aa1f151e0a9470b6306a221e553893c900969"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.8/qamus-0.1.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "aa99d5012cafdfc7ec2e6b1429bf422d24f9cb53b12389ef3f6355ce0ed4c4c0"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v0.1.8/qamus-0.1.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dcf5aa35acc7b3703cba667f81f2916c19b50293468e5a2ba90cf9110c452b69"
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
