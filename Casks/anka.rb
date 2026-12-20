cask "anka" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0-rc.8"
  sha256 arm:   "eeffc83093f3a6b9f7119812e9b6218997f0887f92235cb03218d7cc55f23114",
         intel: "5e24a11c1ce4bf8d16f9813e8d843fe800bd67da57dfabc30fbdc0e23d3ec586"

  url "https://cli.ankatech.com.br/installer/#{version}/anka-setup_darwin_#{arch}"
  name "Anka"
  desc "Installer for the Anka framework"
  homepage "https://github.com/Anka-Tech/homebrew-anka-framework"

  livecheck do
    url "https://cli.ankatech.com.br/v1/bootstrap/darwin/#{arch}?channel=ensaio"
    regex(%r{installer/([^/"]+)/}i)
  end

  # Homebrew 7 stages an extensionless download under the version, not the URL name.
  preflight do
    staged = Dir["#{staged_path}/*"].reject { |f| File.basename(f) == "anka-setup" }
    FileUtils.mv staged.first, "#{staged_path}/anka-setup" if staged.size == 1
    FileUtils.chmod 0755, "#{staged_path}/anka-setup"
  end

  binary "anka-setup"
end
