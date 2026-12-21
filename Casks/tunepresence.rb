cask "tunepresence" do
  version "1.4.0"
  sha256 "24e2b1a29993f9c59058eb3b231469ebe4c256f8677a8982a5ea48c284d3ce5c"

  url "https://github.com/yakisoba0728/TunePresence/releases/download/v#{version}/TunePresence-#{version}.zip"
  name "TunePresence"
  desc "Shows Apple Music, Spotify, Tidal and YouTube Music as Discord Rich Presence"
  homepage "https://github.com/yakisoba0728/TunePresence"

  depends_on macos: ">= :sequoia"

  app "TunePresence.app"

  caveats <<~EOS
    TunePresence is currently ad-hoc signed, so macOS Gatekeeper may block the first launch.
    If that happens, right-click TunePresence in /Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/TunePresence.app"
  EOS
end
