cask "silly-cone-valley" do
  version "0.1.33"

  on_arm do
    sha256 "12f7f046f5190451b04e226bf8a7863746e322b6b3599edfa2cb4db1ded5df38"
    url "https://github.com/bionis-labs/silly-cone-valley/releases/download/v#{version}/scv_#{version}_darwin_arm64.zip"
  end
  on_intel do
    sha256 "f08d27e6661b01751c3843cda927156c62da62104b82fde2623e7bde78a80299"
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
