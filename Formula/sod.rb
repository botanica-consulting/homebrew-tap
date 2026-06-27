# Homebrew formula for sod — Secure-Enclave-backed SSH (the binary is `sd`).
# It BUILDS FROM SOURCE (the prebuilt, signed/notarized .pkg is the no-toolchain route).
#
# Tagged releases are published here automatically by the sod repo's release workflow
# (it fills in the stable `url`/`revision` for the tag). Until v0.1.0 is tagged, install
# the main branch — note this only works once the `sd` rename has landed on main:
#
#   brew install --HEAD botanica-consulting/tap/sod
#
class Sod < Formula
  desc "Secure-Enclave-backed SSH agent and keygen (Touch ID on every signature)"
  homepage "https://github.com/botanica-consulting/sod"
  license "MIT"
  head "https://github.com/botanica-consulting/sod.git", branch: "main"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura          # macOS 13+ (Secure Enclave)

  def install
    # Sources/sod/Version.swift (defines Build.version) is generated + gitignored, so a
    # checkout lacks it; generate it before building (uses git describe, or $SOD_VERSION).
    system "bash", "scripts/gen-version.sh"
    system "swift", "build", "--configuration", "release",
           "--arch", "arm64", "--arch", "x86_64", "--disable-sandbox"
    bin.install ".build/apple/Products/Release/sd"
    man1.install "man/sd.1"
  end

  def caveats
    <<~EOS
      Set sod up to run at login (it never edits your shell files — it prints the
      line for you to paste):

        sd ssh-keygen    # if you don't have a key yet
        sd install       # run the agent at login + print the SSH_AUTH_SOCK line

      Before `brew uninstall`, run `sd uninstall` to remove the login agent.
    EOS
  end

  test do
    assert_match "usage", shell_output("#{bin}/sd ssh-keygen --help 2>&1")
  end
end
