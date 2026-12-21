cask "tunepresence" do
  version "1.5.0"
  sha256 "bfd35e44615531bb9c896a5556ac265ca394c67066e638095b75a828ad1a0552"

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
