# Generated with JReleaser 1.24.0 at 2026-12-30T09:31:44.858827695Z
class Couchmove < Formula
  desc "Couchmove is a database migration tool for Couchbase"
  homepage "https://github.com/tchlyah/couchmove"
  version "3.5"
  license "APACHE-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/tayebchlyah/couchmove/releases/download/v3.5/couchmove-3.5-linux-aarch_64.zip"
    sha256 "f839b1dd53616ea7ad0cb792c131d9711701ebbde971e635293abd5c8fe9b79c"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/tayebchlyah/couchmove/releases/download/v3.5/couchmove-3.5-linux-x86_64.zip"
    sha256 "52a5dabc98f1c1be125d4fa40941c685e1f1e27521603eb0af70146fc567ecbf"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/tayebchlyah/couchmove/releases/download/v3.5/couchmove-3.5-osx.zip"
    sha256 "87079a115525f2f4047cee8b8999ef06b3b856c44d411d2fdea0e8f332bf6fd6"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/tayebchlyah/couchmove/releases/download/v3.5/couchmove-3.5-osx-aarch_64.zip"
    sha256 "da24d9cdfd49c8e1a41676d47ea91a2ba79fc1991a2e31dfcc5f576f6065e729"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/couchmove" => "couchmove"
  end

  def post_install
    if OS.mac?
      Dir["#{libexec}/lib/**/*.dylib"].each do |dylib|
        chmod 0664, dylib
        MachO::Tools.change_dylib_id(dylib, "@rpath/#{File.basename(dylib)}")
        MachO.codesign!(dylib) if Hardware::CPU.arm?
        chmod 0444, dylib
      end
    end
  end

  test do
    output = shell_output("#{bin}/couchmove --version")
    assert_match "3.5", output
  end
end
