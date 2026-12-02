class Tomet < Formula
  desc "Command-line interface and developer tools for the Tomet toolchain"
  homepage "https://github.com/tomet-lang/tomet"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/tomet-lang/tomet/releases/download/v#{version}/tomet-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "4a8a11b84dcfe72d011946f66beef1143567119f40a9757b96c1965647d3a35e"
    end

    on_intel do
      url "https://github.com/tomet-lang/tomet/releases/download/v#{version}/tomet-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7affb3927c79a752e3a6b7beef359cb5cb3d47a843e2d28afdde566763108f98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tomet-lang/tomet/releases/download/v#{version}/tomet-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e7de6a6d7893f997688bf8c9ebbeb43b2c7463399410ffcdcb57f08f82fb840b"
    end

    on_intel do
      url "https://github.com/tomet-lang/tomet/releases/download/v#{version}/tomet-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8952c9b62ec39a96ba56f3c7ff13cbd10162bc952b513a83bf4d123b2f544766"
    end
  end

  def install
    bin.install "tomet", "tomet-lsp"
  end

  test do
    system "#{bin}/tomet", "--version"
    assert_predicate bin/"tomet-lsp", :exist?
  end
end
