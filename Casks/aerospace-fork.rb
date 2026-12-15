cask "aerospace-fork" do
  version "0.1.0"
  sha256 "75be3f434ebf2d4e6535bb3b789180fb81655f091e6ae1f934ad72870a8719c0"

  url "https://github.com/luvpame/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace (luvpame fork)"
  desc "Tiling window manager fork with focus border, workspace bar and layout preview"
  homepage "https://github.com/luvpame/AeroSpace"

  conflicts_with cask: "aerospace"

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"

  # The app is signed with a self-signed certificate for TCC permission stability,
  # not notarized. Strip quarantine in case the download ever carries it
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/AeroSpace.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/.config/aerospace",
    "~/Library/Application Support/bobko.aerospace",
  ]
end
