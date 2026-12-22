cask "cmux-nightly" do
  version "2.0.0-nightly.5101938540601,5101938540601"
  sha256 "8d32ea07927ee546722698c8d6cfe66fe91504909092d5c622812c82d4c9e9f8"

  url "https://files-next.cmux.com/nightly-next/cmux-nightly-next-macos-arm64-#{version.csv.second}.dmg",
      verified: "files-next.cmux.com/nightly-next/"
  name "cmux NIGHTLY"
  desc "Ghostty-based terminal with vertical tabs for AI coding agents (2.0 nightly)"
  homepage "https://www.cmux.dev/"

  livecheck do
    url "https://files-next.cmux.com/nightly-next/appcast-arm64.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "cmux NIGHTLY.app"
  binary "#{appdir}/cmux NIGHTLY.app/Contents/Resources/bin/cmux"

  uninstall launchctl: "application.com.cmuxterm.cua.*",
            quit:      "com.cmuxterm.app.nightly"

  zap trash: [
    "~/.cmux",
    "~/.cmuxterm",
    "~/.config/cmux",
    "~/.local/state/cmux-next",
    "~/Library/Application Scripts/com.cmuxterm.app.nightly.share",
    "~/Library/Application Support/cmux",
    "~/Library/Application Support/com.cmuxterm.app.nightly",
    "~/Library/Caches/cmux",
    "~/Library/Caches/cmux-home",
    "~/Library/Caches/com.cmuxterm.app.nightly",
    "~/Library/Caches/SentryCrash/cmux",
    "~/Library/Containers/com.cmuxterm.app.nightly.share",
    "~/Library/HTTPStorages/com.cmuxterm.app.nightly",
    "~/Library/HTTPStorages/com.cmuxterm.app.nightly.binarycookies",
    "~/Library/Logs/cmux-focus.log",
    "~/Library/Logs/cmux-update.log",
    "~/Library/Logs/com.cmuxterm.app.nightly",
    "~/Library/Preferences/com.cmuxterm.app.nightly.plist",
    "~/Library/WebKit/com.cmuxterm.app.nightly",
  ]
end
