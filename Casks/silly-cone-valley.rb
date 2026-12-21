cask "silly-cone-valley" do
  version "0.1.37"

  on_arm do
    sha256 "d1c4f6e1dc91894389c76c7e516e08b05c2afa9b88290645e015a0419cfd9968"
    url "https://github.com/bionis-labs/silly-cone-valley/releases/download/v#{version}/scv_#{version}_darwin_arm64.zip"
  end
  on_intel do
    sha256 "d50521099de57b53b7c74b18e8cfc64a192a50ddc58354decb9b17dc6940ffe2"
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
