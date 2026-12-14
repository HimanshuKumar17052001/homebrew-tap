# frozen_string_literal: true

cask "localhost-control-center" do
  version "0.2.2"
  sha256 "cdd8dffe771c088a15159c9d7b2c5e61d493934df7ec290b51594dd574bbeac8"

  url "https://github.com/HimanshuKumar17052001/localhost-control-center/releases/download/v#{version}/LocalhostControlCenter-#{version}.dmg"
  name "Localhost Control Center"
  desc "Notch utility for ports, containers, commands and cluster context"
  homepage "https://github.com/HimanshuKumar17052001/localhost-control-center"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "LocalhostControlCenter.app"

  uninstall quit: "dev.localhostcontrolcenter.app"

  zap trash: [
    "~/Library/Application Support/LocalhostControlCenter",
    "~/Library/Preferences/dev.localhostcontrolcenter.app.plist",
  ]

  caveats <<~EOS
    Localhost Control Center is signed ad hoc and not notarized, so macOS
    blocks its first launch. Open it once, then click Open Anyway in
    System Settings > Privacy & Security, or run:
      xattr -dr com.apple.quarantine "#{appdir}/LocalhostControlCenter.app"

    For command toasts and the production check, add this line to ~/.zshrc:
      [[ -r "$HOME/Library/Application Support/LocalhostControlCenter/lcc.zsh" ]] && source "$HOME/Library/Application Support/LocalhostControlCenter/lcc.zsh"
  EOS
end
