cask "prorab" do
  version "0.7.0"
  sha256 "7fef91b9d0d02ff0c40a3a5ab6626afceaa2667471672720225fe0fc4cd32c28"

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
