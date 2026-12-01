class Datapi < Formula
  include Language::Python::Virtualenv

  desc "Schema-to-API engine generating OpenAPI 3.1, FastAPI, and multi-cloud Terraform"
  homepage "https://github.com/creova-gif/datapi"
  url "https://github.com/creova-gif/datapi/releases/download/v0.2.0/datapi_cli-0.2.0.tar.gz"
  sha256 "e8513b5f51062806954554260ca889bc59c815b9f1f5a7d9fdb0abdfc5f714a8"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/datapi --version")

    (testpath/"data.csv").write <<~EOS
      id,name
      1,widget
    EOS
    system bin/"datapi", "generate", "--data", "data.csv", "--out", "out"
    assert_path_exists testpath/"out/app/main.py"
  end
end
