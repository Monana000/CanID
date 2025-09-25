import os
import subprocess
from setuptools import setup
from setuptools.command.install import install

class PostInstallCommand(install):
    def run(self):
        install.run(self)
        script = os.path.join(os.path.dirname(__file__), "post-link.sh")
        subprocess.call(["bash", script])

setup(
    name="fix-gsl",
    version="0.1",
    description="Symlink libgsl.so.25 to libgsl.so.27 for eigensoft compatibility",
    packages=["fix_gsl"],
    include_package_data=True,
    cmdclass={"install": PostInstallCommand},
)

