# Pre-release series (2.10.x alpha/beta/rc). Keg-only so `hypershell` stays the default.
class HypershellAT210 < Formula
  include Language::Python::Virtualenv

  desc "Process shell commands over a distributed, asynchronous queue"
  homepage "https://hypershell.org"
  url "https://files.pythonhosted.org/packages/a8/09/3685787d41a298b218f5c520bca60f99fdecd22cdc5c2a82a264677556c3/hypershell-2.10.0a1.tar.gz"
  sha256 "723c62b2a4eedba693ba0694448ce2919749fc1487ba5845ed1ecb7fb5a4491c"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/hypershell/hypershell.git"
    regex(/^v?(2\.10(?:\.\d+)+(?:(?:a|b|rc)\d+)?)$/i)
  end

  bottle do
    root_url "https://github.com/hypershell/hypershell/releases/download/2.10.0a1"
    sha256 cellar: :any, arm64_golden_gate: "560a13a0b9cfb2600e82099ab7d277f9a4f5f628a2f8e849cd134ed2d126f5f3"
  end

  keg_only :versioned_formula

  # `maturin` builds uuid-utils (the `uuid7` extra); `pkgconf` and `rust` are for bcrypt (via paramiko)
  # and uuid-utils; psutil and zstandard compile with clang.
  depends_on "maturin" => :build
  depends_on "pkgconf" => :build
  depends_on "rust" => :build
  depends_on "cryptography"
  depends_on "libpq"
  depends_on "libsodium" # for pynacl (via paramiko)
  depends_on "libyaml"
  depends_on "python@3.15"

  # PostgreSQL support uses pure-Python psycopg against Homebrew's libpq (the `postgres-system` extra).
  pypi_packages package_name:     "hypershell[postgres-system,uuid7,cron,zstd]",
                exclude_packages: "cryptography"

  resource "bcrypt" do
    url "https://files.pythonhosted.org/packages/d4/36/3329e2518d70ad8e2e5817d5a4cac6bba05a47767ec416c7d020a965f408/bcrypt-5.0.0.tar.gz"
    sha256 "f748f7c2d6fd375cc93d3fba7ef4a9e3a092421b8dbf34d8d4dc06be9492dfdd"
  end

  resource "cmdkit" do
    url "https://files.pythonhosted.org/packages/b9/6c/b68b40b63f126fb01af17fce206a4f3b75687bc96a8a000031b6f5b357b2/cmdkit-2.8.0.tar.gz"
    sha256 "0c279bc2ea64bdbb0cff05ddf6f0781986ad0c7c60bfd5a4b85093ed9bd6b547"
  end

  resource "croniter" do
    url "https://files.pythonhosted.org/packages/54/17/3c60d4cf8c8768f8a116328f94ddb2f205e64d5afbb1bcb85f315bfbbf42/croniter-7.0.0.tar.gz"
    sha256 "a0b2568303c774f6a4ea2d4ce2e72b1ee911029c7070d64a1befe05cdb107f5a"
  end

  resource "invoke" do
    url "https://files.pythonhosted.org/packages/33/f6/227c48c5fe47fa178ccf1fda8f047d16c97ba926567b661e9ce2045c600c/invoke-3.0.3.tar.gz"
    sha256 "437b6a622223824380bfb4e64f612711a6b648c795f565efc8625af66fb57f0c"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/16/fc/cee2c45553c9a9bf77d8b0c391560c556d7ed756b1f0bb35eb5d48db09ea/markdown_it_py-4.3.0.tar.gz"
    sha256 "91a58fa5b72c71a40cf7177250fd767480d7a2bb3ac426ccfb76fb90305fdaaa"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "paramiko" do
    url "https://files.pythonhosted.org/packages/76/cb/b1fde76618d84b1acf54d3d03d2b833ba5878afd12b9899346cc080f209d/paramiko-5.1.0.tar.gz"
    sha256 "239b5f9b2a53006cd54f83cf8495ee742083708ead947882c8dd2786de79f39b"
  end

  resource "psutil" do
    url "https://files.pythonhosted.org/packages/aa/c6/d1ddf4abb55e93cebc4f2ed8b5d6dbad109ecb8d63748dd2b20ab5e57ebe/psutil-7.2.2.tar.gz"
    sha256 "0746f5f8d406af344fd547f1c8daa5f5c33dbc293bb8d6a16d80b4bb88f59372"
  end

  resource "psycopg" do
    url "https://files.pythonhosted.org/packages/b4/74/ff710399dfa9fe9b546c2f5a05ea2f9b9d1dc2145c0b59e53a3fa2013679/psycopg-3.3.9.tar.gz"
    sha256 "87c1d85c3e0e88e811d3c0b3808f947bd967c6faf34af6cd86fd021f77793d6c"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  resource "pynacl" do
    url "https://files.pythonhosted.org/packages/d9/9a/4019b524b03a13438637b11538c82781a5eda427394380381af8f04f467a/pynacl-1.6.2.tar.gz"
    sha256 "018494d6d696ae03c7e656e5e74cdfd8ea1326962cc401bcf018f1ed8436811c"
  end

  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/18/39/b3927f3616f6223832f9b760e4208e8a7c7e1dea2b4d9ad7d32a5d214c3a/python_dateutil-4.0.0.tar.gz"
    sha256 "d7295ff14fdc0f92f662100bfb6c551d160ca090f2939f1ec5b9794265c03f06"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "sqlalchemy" do
    url "https://files.pythonhosted.org/packages/3f/69/b87a540f6888ebc1f63a6e6138e8dc0827331a9be7c5eb15e3bd40a76281/sqlalchemy-2.1.9.tar.gz"
    sha256 "d700a8b2edfb26282a470333d6bc4a454c4acda4d201a3bea7b72fa76c217d28"
  end

  resource "tomli" do
    url "https://files.pythonhosted.org/packages/b0/78/9ad63712633ed3ab5cc1a648d863d7e7da371e9425e209555a0fe711b695/tomli-2.5.0.tar.gz"
    sha256 "264507556cd8b8c8e7c6ee037cdf443a463f03f4c958e57195e3d369711b8ff6"
  end

  resource "tomli-w" do
    url "https://files.pythonhosted.org/packages/19/75/241269d1da26b624c0d5e110e8149093c759b7a286138f4efd61a60e75fe/tomli_w-1.2.0.tar.gz"
    sha256 "2dd14fac5a47c27be9cd4c976af5a12d87fb1f0b4512f81d69cce3b35ae25021"
  end

  resource "tomlkit" do
    url "https://files.pythonhosted.org/packages/c9/85/4a7c68111c057a6498f5bc721ef93b388b420bb31d7020759f18a5f0c2ec/tomlkit-0.15.3.tar.gz"
    sha256 "b3c3020ec1a4bd469d12e31fb4da938e7f6ba758cdbec3fd9047db63120eaf81"
  end

  resource "typing-extensions" do
    url "https://files.pythonhosted.org/packages/f6/cc/6253133b5bb138fc3306cebfbda2c520f545d36b5be2c7255cc528bb45d6/typing_extensions-4.16.0.tar.gz"
    sha256 "dc983d19a509c94dba722ee6abd33940f7c05a89e243c47e907eb4db6f1a43e5"
  end

  resource "tzdata" do
    url "https://files.pythonhosted.org/packages/7a/29/6a1391d31cd00ff9e927215a224a880e1e84e826b64ba80a499e51c074d8/tzdata-2026.6.tar.gz"
    sha256 "85d2cd9c09f81f0bb29db27759fc83af4f1e620efb814f8c5bf8b4cc4feece6d"
  end

  resource "uuid-utils" do
    url "https://files.pythonhosted.org/packages/52/f5/3ed2797f0ecbb663d7ea1e4094c1b0de073c52fb7d68c99c8fd96d61cb5e/uuid_utils-1.3.0.tar.gz"
    sha256 "1c190a164ffaddfeb3ed5c2b01903b57330dd8857be7a63e05eda4e7c10c66b2"
  end

  resource "zstandard" do
    url "https://files.pythonhosted.org/packages/fd/aa/3e0508d5a5dd96529cdc5a97011299056e14c6505b678fd58938792794b1/zstandard-0.25.0.tar.gz"
    sha256 "7713e1179d162cf5c7906da876ec2ccb9c3a9dcbdffef0cc7f70c3667a205f0b"
  end

  def install
    ENV["SODIUM_INSTALL"] = "system"
    venv = virtualenv_install_with_resources without: "psycopg"

    # Point psycopg at our keg-only libpq; its `pg_config --libdir` fallback fails off PATH.
    resource("psycopg").stage do
      inreplace "psycopg/pq/_pq_ctypes.py", "libname := find_libpq_full_path()",
                                            "libname := '#{formula_opt_lib("libpq")}/#{shared_library("libpq")}'"
      venv.pip_install Pathname.pwd
    end

    # The wheel's shared-data lands completions under libexec/share; man pages are linked by the venv helper.
    bash_completion.install_symlink libexec/"share/bash-completion/completions/hs"
    zsh_completion.install_symlink libexec/"share/zsh/site-functions/_hs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hs --version")
    system libexec/"bin/python", "-c", "import psycopg; assert psycopg.pq.version() > 0"
    assert_equal "hello\n", pipe_output("#{bin}/hs cluster --num-threads 1 --no-db", "echo hello\n")
  end
end
