cask "lectern" do
  version "2.17.0"
  sha256 "2e6e4cc9eb57322dbd1634c6da7fb5bb4f0e9ff44bc159d7a435db65084befb0"

  url "https://github.com/stegra05/Lectern/releases/download/v#{version}/Lectern-macOS.dmg",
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
