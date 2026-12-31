cask "prorab" do
  version "0.6.0"
  sha256 "d57dfc0b3c50093958dbc97401a9a5c34363ba3feb25fa084268ae07f264a0bc"

  url "https://github.com/s-mage/prorab/releases/download/v#{version}/Prorab-v#{version}-macos-arm64.zip"
  name "Prorab"
  desc "Native macOS Foreman Procfile GUI powered by libghostty-vt"
  homepage "https://github.com/s-mage/prorab"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Prorab.app"
  binary "#{appdir}/Prorab.app/Contents/MacOS/prorab"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Prorab.app"],
        must_succeed: false,
        print_stderr: false
  end

  caveats <<~EOS
    To install the optional coding-agent skill:
      prorab skill --install
  EOS

  zap trash: [
    "~/Library/Application Support/Prorab",
    "~/Library/Logs/Prorab",
  ]
end
