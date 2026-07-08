cask "lectern" do
  arch arm: "aarch64", intel: "x64"

  version "2.0.0"
  sha256 arm:   "35e517f2995ee33b370bf7f7a8591ad5853562426091a9572e3ad6394325dd28",
         intel: "d474d56c1c6962414d424780ec6cd4fbb453c0772a30d5a6a51b3350d1a0402b"

  url "https://github.com/stegra05/Lectern/releases/download/v#{version}/Lectern_#{version}_#{arch}.dmg",
      verified: "github.com/stegra05/Lectern/"
  name "Lectern"
  desc "Turn lecture PDFs into Anki flashcards you can trust"
  homepage "https://stegra05.github.io/Lectern/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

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

    or reinstall with:

      brew reinstall --cask --no-quarantine lectern
  EOS
end
