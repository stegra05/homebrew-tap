cask "lectern" do
  arch arm: "aarch64", intel: "x64"

  version "2.13.0"
  sha256 arm:   "97187c42067e5caa19c21935f4ddb38aa3e28c77d22a9c741c627dc4493d3d2c",
         intel: "89f3ab8004f4913666e73d8fe2730029c6842fbfc7c8fde78d71dda46901b8cc"

  url "https://github.com/stegra05/Lectern/releases/download/v#{version}/Lectern_#{version}_#{arch}.dmg",
      verified: "github.com/stegra05/Lectern/"
  name "Lectern"
  desc "Turn lecture PDFs into Anki flashcards you can trust"
  homepage "https://stegra05.github.io/Lectern/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Lectern.app"

  zap trash: [
    "~/Library/Application Support/com.steffengrabert.lectern",
    "~/Library/Caches/com.steffengrabert.lectern",
    "~/Library/Preferences/com.steffengrabert.lectern.plist",
    "~/Library/Saved Application State/com.steffengrabert.lectern.savedState",
    "~/Library/WebKit/com.steffengrabert.lectern",
  ]

  caveats <<~EOS
    Lectern is not yet notarized with Apple. If macOS reports the app as
    damaged, clear the quarantine flag:

      xattr -cr "#{appdir}/Lectern.app"
  EOS
end
