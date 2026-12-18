cask "freetube" do
  arch arm: "arm64", intel: "x64"

  version "0.26.1"
  sha256 arm:   "cc05eed309ea50005f69e8c082cabe75b94732f434477b77362e20393df0692b",
         intel: "2950663415b697bceef2e0feff2f92e8502b234cddd00ca2baea789de99e2670"

  url "https://github.com/FreeTubeApp/FreeTube/releases/download/v#{version}-beta/freetube-#{version}-beta-mac-#{arch}.dmg"
  name "FreeTube"
  desc "YouTube player focusing on privacy"
  homepage "https://freetubeapp.io/"

  depends_on macos: :monterey

  app "FreeTube.app"

  # FreeTube nie ma podpisu Apple Developer ID ani notaryzacji,
  # więc bez zdjęcia kwarantanny Gatekeeper blokuje uruchomienie.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/FreeTube.app"],
        writable_paths: ["FreeTube.app"],
        writable_base:  :appdir
  end

  uninstall quit: "io.freetubeapp.freetube"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.freetubeapp.freetube.sfl*",
    "~/Library/Application Support/FreeTube",
    "~/Library/Preferences/io.freetubeapp.freetube.plist",
    "~/Library/Saved Application State/io.freetubeapp.freetube.savedState",
  ]
end
