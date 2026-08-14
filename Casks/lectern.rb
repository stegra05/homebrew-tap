cask "lectern" do
  arch arm: "aarch64", intel: "x64"

  version "2.14.0"
  sha256 arm:   "715ff162a37edca2fddd6950ca33aa7b0f28ac2e9e54b6a64bc6ff19c82dd197",
         intel: "49d25eeab66f0a92a0708ecca7e781ddc29456476b088243e5581d005b1c60b7"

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
