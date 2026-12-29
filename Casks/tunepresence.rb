cask "tunepresence" do
  version "1.6.1"
  sha256 "930d25f33aa6556d1ff0017f2477df93aa7df94376489288a321f2347aedc1f8"

  url "https://github.com/yakisoba0728/TunePresence/releases/download/v#{version}/TunePresence-#{version}.zip"
  name "TunePresence"
  desc "Shows Apple Music, Spotify, Tidal and YouTube Music as Discord Rich Presence"
  homepage "https://github.com/yakisoba0728/TunePresence"

  depends_on macos: :sequoia

  app "TunePresence.app"

  caveats <<~EOS
    TunePresence is currently ad-hoc signed, so macOS Gatekeeper may block the first launch.
    If that happens, right-click TunePresence in /Applications and choose Open, or run:
      xattr -dr com.apple.quarantine "#{appdir}/TunePresence.app"
  EOS
end
