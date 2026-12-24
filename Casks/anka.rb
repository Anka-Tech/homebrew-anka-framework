cask "anka" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0-rc.10"
  sha256 arm:   "d4c8dd3b1d8ec782c7a171ad5ae4602fe485d3483585afb2390934e77dfcdc10",
         intel: "d1294cfa03bad23dc2c92ae1ebc13b187e9df593e25f7959962b2aa27602e129"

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
