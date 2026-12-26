cask "silly-cone-valley" do
  version "0.1.46"

  on_arm do
    sha256 "02f7d77ffc94caca645b7d1e5e67473659c0ebf5512d5c43f80c46a62740c9b8"
    url "https://github.com/bionis-labs/silly-cone-valley/releases/download/v#{version}/scv_#{version}_darwin_arm64.zip"
  end
  on_intel do
    sha256 "6ce7e3be06f46a6bf25a770f65520fc512a0465222a43a8a3262e8c5e33f4ee8"
    url "https://github.com/bionis-labs/silly-cone-valley/releases/download/v#{version}/scv_#{version}_darwin_amd64.zip"
  end

  name "Silly-Cone Valley"
  desc "Company of AI personas that runs on your machine"
  homepage "https://github.com/bionis-labs/silly-cone-valley"

  depends_on macos: :monterey

  app "scv.app", target: "Silly-Cone Valley.app"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Silly-Cone Valley.app"]
    end
  end

  uninstall quit: "com.bionislabs.scv"
end
