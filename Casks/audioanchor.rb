# Source of truth for the cask in danielmeint/homebrew-tap. The release workflow
# copies it there with version and sha256 rewritten to the published zip.
cask "audioanchor" do
  version "0.2.0"
  sha256 "8756f1714122a8e382281e9ee8d28ab1249f56e8f8ca5a484b5df6dc69f34114"

  url "https://github.com/danielmeint/audioanchor/releases/download/v#{version}/AudioAnchor-#{version}.zip"
  name "AudioAnchor"
  desc "Menu bar app that keeps your preferred audio input/output device as default"
  homepage "https://github.com/danielmeint/audioanchor"

  depends_on macos: :ventura

  app "AudioAnchor.app"

  zap trash: [
    "~/Library/Preferences/com.danielmeint.audioanchor.plist",
  ]
end
