class BetterAnonymity < Formula
  desc "MacOS Security, Privacy & Anonymity Tools"
  homepage "https://github.com/better-wealth/better-anonymity"
  url "https://github.com/better-wealth/better-anonymity/archive/refs/tags/v1.0.5.tar.gz"
  sha256 "79ec7627b60a3d19d9aa0b50a042a3a093b511146a802c2e9b6e31693d68f99b"
  license "MIT"
  head "https://github.com/better-wealth/better-anonymity.git", branch: "main"

  def install
    # Install specific directories to libexec to ensure correct structure
    libexec.install "bin", "lib", "README.md", "LICENSE"
    
    # Symlink the main binary from libexec/bin to the global bin directory
    bin.install_symlink libexec/"bin/better-anonymity"
    
    # Create aliases pointing to the SAME target in libexec
    bin.install_symlink libexec/"bin/better-anonymity" => "better-anon"
    bin.install_symlink libexec/"bin/better-anonymity" => "b-a"
  end

  def caveats
    <<~EOS
      You can now run 'better-anonymity', 'better-anon', or 'b-a'.
      
      To start using the tool, run:
        b-a
        
      To check your privacy score:
        b-a diagnose
    EOS
  end

  test do
    assert_match "Usage", shell_output("#{bin}/better-anonymity help")
  end
end
