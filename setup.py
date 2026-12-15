"""Installer for the imio.history package."""

from setuptools import find_packages
from setuptools import setup


long_description = (
    open("README.rst").read() + "\n" + "Contributors\n"
    "============\n" + "\n" + open("CHANGES.rst").read() + "\n"
)


setup(
    name="imio.history",
    version="2.0.0.dev0",
    description="Imio history",
    long_description=long_description,
    # Get more from http://pypi.python.org/pypi?%3Aaction=list_classifiers
    classifiers=[
        "Development Status :: 6 - Mature",
        "Environment :: Web Environment",
        "Framework :: Plone",
        "Framework :: Plone :: 6.2",
        "License :: OSI Approved :: GNU General Public License v2 (GPLv2)",
        "Programming Language :: Python",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
        "Programming Language :: Python :: 3.12",
        "Programming Language :: Python :: 3.13",
    ],
    keywords="Python Plone",
    author="IMIO",
    author_email="dev@imio.be",
    url="http://pypi.python.org/pypi/imio.history",
    license="GPL",
    packages=find_packages("src"),
    package_dir={"": "src"},
    include_package_data=True,
    zip_safe=False,
    python_requires=">=3.10",
    install_requires=[
        "Plone",
        "setuptools",
        "plone.api",
        "imio.helpers",
        "imio.prettylink",
    ],
    extras_require={
        "test": [
            "plone.app.testing",
            "plone.app.robotframework",
            "ipdb",
        ],
    },
    entry_points="""
    [z3c.autoinclude.plugin]
    target = plone
    """,
)
