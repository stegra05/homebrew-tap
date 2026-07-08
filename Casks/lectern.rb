cask "lectern" do
  arch arm: "aarch64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "5d683d5f7db55d907d3d39bc54ca272cd5c720cee49bf5ee044819c0364da493",
         intel: "a9c2aed42f3c8d752e93ca798068699023b2f43800fb8967c07c4b907c4e0d90"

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
