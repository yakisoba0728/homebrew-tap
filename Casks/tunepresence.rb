cask "tunepresence" do
  version "1.6.2"
  sha256 "7682f584af776e2eb4b3d31547239587f1897f0f97a2a88582e7b3d5c9aad5be"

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
