cask "aerospace" do
  version "0.1.0"
  sha256 "75be3f434ebf2d4e6535bb3b789180fb81655f091e6ae1f934ad72870a8719c0"

  url "https://github.com/luvpame/AeroSpace/releases/download/v#{version}/AeroSpace-v#{version}.zip"
  name "AeroSpace (luvpame fork)"
  desc "Tiling window manager fork with focus border, workspace bar and layout preview"
  homepage "https://github.com/luvpame/AeroSpace"

  app "AeroSpace-v#{version}/AeroSpace.app"
  binary "AeroSpace-v#{version}/bin/aerospace"

  # The app is signed with a self-signed certificate for TCC permission stability,
  # not notarized. Strip quarantine from everything staged, or Gatekeeper blocks
  # the CLI binary with a malware warning even though the app itself opens
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{staged_path}}"],
        writable_paths: ["{{staged_path}}"],
        must_succeed:   false
  end

  zap trash: [
    "~/.config/aerospace",
    "~/Library/Application Support/bobko.aerospace",
  ]
end
