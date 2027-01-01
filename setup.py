import setuptools

with open("README.md") as fh:
    long_description = fh.read()

with open("requirements.in") as f:
    requirements = f.read().splitlines()

setuptools.setup(
    name="garmin-daily",
    author="Andrey Sorokin",
    author_email="andrey@sorokin.engineer",
    description=("Aggregate data from Garmin Connect daily."),
    entry_points={
        "console_scripts": [
            "garmin-daily=garmin_daily.main:main",
        ],
    },
    long_description=long_description,
    long_description_content_type="text/markdown",
    url="https://andgineer.github.io/garmin-daily/en/",
    package_dir={"": "src"},
    packages=setuptools.find_packages(where="src"),
    install_requires=requirements,
    python_requires=">=3.9",  # Because of using `Annotated`
    keywords="Garmin Connect Health Google Sheets",
    classifiers=[
        "Programming Language :: Python :: 3",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
    ],
)
