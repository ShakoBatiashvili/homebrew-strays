class Strays < Formula
  desc "See and stop forgotten dev servers, AI sessions and scripts (menu bar and CLI)"
  homepage "https://github.com/ShakoBatiashvili/strays"
  url "https://github.com/ShakoBatiashvili/strays/releases/download/v0.2.0/strays-0.2.0.tar.gz"
  sha256 "714490d3e4d0f19f6f79971dad77845c04e522730ff44c5b3638a04dfa459bfc"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    # Homebrew's build sandbox cannot host SwiftPM's own sandbox.
    ENV["SWIFTPM_FLAGS"] = "--disable-sandbox"
    system "scripts/build-app.sh"
    # Install the whole signed bundle, then link the CLI *into* it. `bin.install` would move the helper
    # out of the bundle and break the app's code-signature seal.
    prefix.install "dist/Strays.app"
    bin.install_symlink prefix/"Strays.app/Contents/Helpers/strays"
  end

  def caveats
    <<~EOS
      The menu-bar app was built at:
        #{opt_prefix}/Strays.app
      Copy it to your Applications folder and open it:
        cp -R "#{opt_prefix}/Strays.app" ~/Applications/ && open ~/Applications/Strays.app
      After `brew upgrade strays`, copy it again to update it.
    EOS
  end

  test do
    assert_match "strays #{version}", shell_output("#{bin}/strays version")
    assert_match "USAGE", shell_output("#{bin}/strays help")
    system "/usr/bin/codesign", "--verify", "--strict", prefix/"Strays.app"
  end
end
