# Homebrew formula for decree (https://github.com/doruksahin/decree).
#
# decree is distributed from GitHub Releases, not PyPI (the PyPI name `decree`
# belongs to an unrelated third-party project). This formula builds a dedicated
# virtualenv and pip-installs decree from the release sdist, letting pip resolve
# decree's dependencies (pydantic, networkx, mcp, scipy, scikit-learn, …) from
# PyPI wheels at install time. Vendoring those heavy scientific deps as Homebrew
# `resource` blocks is impractical, so this is a deliberate custom-tap formula
# (plain pip, no pinned resources) and is not intended for homebrew-core.
#
# url/sha256 below are managed by decree's release workflow (the `homebrew`
# job), which rewrites both lines on every `vX.Y.Z` release.
class Decree < Formula
  include Language::Python::Virtualenv

  desc "Software decision lifecycle toolkit for PRDs, ADRs, and SPECs"
  homepage "https://github.com/doruksahin/decree"
  url "https://github.com/doruksahin/decree/releases/download/v3.2.1/decree-3.2.1.tar.gz"
  sha256 "f766cce3532f4f07541ee3617e004fb9e07e32df03a3f45796172cc626e89a29"
  license "MIT"

  depends_on "python@3.13"

  def install
    # virtualenv_create gives us the venv; install with plain pip (not the
    # resource-vendoring DSL, which passes --no-deps) so decree's dependencies
    # resolve from PyPI wheels.
    virtualenv_create(libexec, "python3.13")
    system libexec/"bin/pip", "install", "--verbose", buildpath
    bin.install_symlink libexec/"bin/decree"
  end

  test do
    assert_match "decree", shell_output("#{bin}/decree --version")
  end
end
