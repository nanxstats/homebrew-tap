cask "quarto" do
  version "1.11.10"
  sha256 "aa374b5a9ca579698932daa00e330bf53917f8043bf963685ce126b7d51fa86f"

  url "https://github.com/quarto-dev/quarto-cli/releases/download/v#{version}/quarto-#{version}-macos.tar.gz"
  name "Quarto"
  desc "Scientific and technical publishing system built on Pandoc"
  homepage "https://quarto.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  # The bundled arm64 `pandoc` is built for macOS 15 or later.
  depends_on macos: :sequoia

  binary "bin/quarto"

  # The archive also bundles x86_64 copies of every tool, which are never used
  # on Apple Silicon.
  postflight_steps do
    remove "bin/tools/x86_64", recursive: true
  end

  zap trash: [
    "~/Library/Application Support/quarto",
    "~/Library/Application Support/quarto-writer",
    "~/Library/Caches/quarto",
  ]
end
