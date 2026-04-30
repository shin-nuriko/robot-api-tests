# Robot Framework API Starter

This project contains a minimal Robot Framework API automation setup.

## 1) Install Python

### Windows (Recommended for this repo)

Run in PowerShell:

```powershell
winget install --id Python.Python.3.12 -e
```

After installation, close/reopen PowerShell, then verify:

```powershell
python --version
pip --version
```

### macOS

Install Python 3 with Homebrew:

```bash
brew install python
```

Verify:

```bash
python3 --version
pip3 --version
```

### Ubuntu

Install Python 3 and pip:

```bash
sudo apt update
sudo apt install -y python3 python3-pip python3-venv
```

Verify:

```bash
python3 --version
pip3 --version
```

## 2) Install test dependencies

From this project folder, install dependencies:

```bash
pip install -r requirements.txt
```

If your system uses `python3`/`pip3` instead of `python`/`pip`, use:

```bash
python3 -m pip install -r requirements.txt
```

## 3) Run tests

Run all suites:

```bash
python -m robot tests
```

If needed:

```bash
python3 -m robot tests
```

Reports will be generated in the same folder:
- `log.html`
- `report.html`
- `output.xml`
