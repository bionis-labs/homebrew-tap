cask "silly-cone-valley" do
  version "0.1.41"

  on_arm do
    sha256 "642464ea844a3ab7a82e42da1231020af77c1f4f883a2a88a27e18544f9d073a"
    url "https://github.com/bionis-labs/silly-cone-valley/releases/download/v#{version}/scv_#{version}_darwin_arm64.zip"
  end
  on_intel do
    sha256 "e8a7bba5a3a66ebe7bd2cb8f81ff7f28cc2d1698f4eaa39c7ca754e0b4561f37"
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
