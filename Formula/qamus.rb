class Qamus < Formula
  desc "English↔French bilingual dictionary for the terminal (offline data)"
  homepage "https://github.com/korex-f/qamus"
  version "0.1.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v#{version}/qamus-#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "188e4ee764489f486e5605136e6b4df7400188f73d0a8ee3ebbbbdb6b1e14fca"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v#{version}/qamus-#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "b5a8dec5d38344f08804df022ae36490af0ac2edc1b2685657c9a85f6391dd54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/korex-f/qamus/releases/download/v#{version}/qamus-#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8460a0fca744655e967beb809e0a8e9dae1b4002556f48719ad9e066957bd27d"
    end
    on_intel do
      url "https://github.com/korex-f/qamus/releases/download/v#{version}/qamus-#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "559ebed7ab27b5c3be4cf1f533dd99a5f9b235ccf3a270c77acb5d4837016dd4"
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
