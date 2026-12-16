cask "silly-cone-valley" do
  version "0.1.0"

  on_arm do
    sha256 "27493aa9bf98dbb70d7ea8221f7870119bdac7e73bdb0f92d781a80abd9ef43d"
    url "https://github.com/bionis-labs/silly-cone-valley/releases/download/v#{version}/scv_#{version}_darwin_arm64.zip"
  end
  on_intel do
    sha256 "676c8d32a0d7ac9dbe960db5f060734506163fcb093415b8fa40f12106b58e5f"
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
