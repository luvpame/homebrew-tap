cask "aerospace" do
  version "dev.8"
  sha256 "4b641a6a92198d7bc5928bd9279a7cc5e16d7a71921ba04139246ec2fcb41d58"

  url "https://github.com/luvpame/AeroSpace/releases/download/dev/AeroSpace-v#{version}.zip"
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
