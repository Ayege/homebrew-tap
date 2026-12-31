# Homebrew formula for Cigua, written from the files of the v0.1.0 release.
class Cigua < Formula
  include Language::Python::Shebang

  desc "Open-source security scanner for AI agents, MCP servers, skills and model files"
  homepage "https://github.com/Ayege/Cigua"
  license "Apache-2.0"

  depends_on "python@3.13"

  on_macos do
    on_intel do
      url "https://github.com/Ayege/Cigua/releases/download/v0.1.0/cigua_0.1.0_darwin_amd64.tar.gz"
      sha256 "51aa144a6e2116b89c76a357c324ecb81adf858f07a79f8d00606b711cd115a0"
    end
    on_arm do
      url "https://github.com/Ayege/Cigua/releases/download/v0.1.0/cigua_0.1.0_darwin_arm64.tar.gz"
      sha256 "9b0ae9c58406c12843f00ab8ec6d5c69fe5ef5487a8a486b9f9f8beec2ad1cbc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Ayege/Cigua/releases/download/v0.1.0/cigua_0.1.0_linux_amd64.tar.gz"
      sha256 "102f8bba18aa08661b71845f7a713b4b1bd9f82cd822d0a2ae8736c252649313"
    end
    on_arm do
      url "https://github.com/Ayege/Cigua/releases/download/v0.1.0/cigua_0.1.0_linux_arm64.tar.gz"
      sha256 "5042db13f998f1b0ffea383c158f3eb89d685b2c7a2482d51bfa9f5bbfc77138"
    end
  end

  def install
    bin.install "cigua", "cigua-agent-config-scanner"
    bin.install "plugins/pickle-scanner/scanner.py" => "cigua-pickle-scanner"
    rewrite_shebang detected_python_shebang, bin/"cigua-pickle-scanner"
  end

  def caveats
    <<~EOS
      Check the setup with: cigua doctor
    EOS
  end

  test do
    assert_match "cigua", shell_output("#{bin}/cigua version")
  end
end
