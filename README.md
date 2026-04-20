# __PROJECT__

> One-line description of what this project does.

Three ways to run it:

- [**Portable**](#portable-no-install) — no install, just run the binary
- [**Install as a background service**](#install-as-a-background-service) — runs at login, auto-restarts
- [**Uninstall**](#uninstall-the-service) — fully remove the service

## Portable (no install)

Download the binary for your OS from the [Releases](../../releases) page and run it.

```sh
# macOS
chmod +x __PROJECT__-macos
./__PROJECT__-macos
```

```cmd
:: Windows
__PROJECT__-windows.exe
```

From source (requires Python 3.9+):

```sh
python3 __PROJECT__.py
```

## Install as a background service

User-level only, no admin/sudo required. Survives reboots, restarts on crash. Stops if the user logs out.

**macOS:**

```sh
./install/macos/install.sh /path/to/__PROJECT__-macos
```

**Windows** (PowerShell):

```powershell
.\install\windows\install.ps1 -BinaryPath C:\path\to\__PROJECT__-windows.exe
```

## Uninstall the service

```sh
./install/macos/uninstall.sh
```

```powershell
.\install\windows\uninstall.ps1
```

## Build locally

```sh
pip install pyinstaller
pyinstaller --onefile --name __PROJECT__ __PROJECT__.py
```

CI builds both platforms on every push via `.github/workflows/build.yml`. Tagging `v*` publishes a GitHub Release with both binaries.
