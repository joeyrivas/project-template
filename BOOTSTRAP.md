# Bootstrapping a new project from this template

This template gives you, out of the box:

- A runnable Python entry point (`__PROJECT__.py`)
- **Cross-platform binaries** via PyInstaller — no Python required on the target machine
- **GitHub Actions CI** that builds macOS + Windows binaries on every push, and auto-publishes a GitHub Release on `v*` tags
- **Install scripts** for both OSes that register the binary as a user-level background service (LaunchAgent on macOS, Scheduled Task on Windows). No admin/sudo required.
- A **README** with portable / install / uninstall sections pre-structured

## 1. Create your repo from the template

One command:

```sh
gh repo create my-new-project --template joeyrivas/project-template --public --clone
cd my-new-project
```

(Use `--private` if you prefer.)

## 2. Rename `__PROJECT__`

Everything that refers to the project name uses the literal string `__PROJECT__`. Pick your name (lowercase, dashes — e.g. `my-new-project`) and find-replace:

```sh
NAME=my-new-project
# On macOS BSD sed uses -i '' ; on Linux use -i
grep -rl '__PROJECT__' . --exclude-dir=.git | xargs sed -i '' "s/__PROJECT__/$NAME/g"
mv __PROJECT__.py "${NAME//-/_}.py"   # Python files use underscores
```

Open the new `*.py` file, the workflow, and the install scripts to confirm everything looks right. Update `README.md`'s one-line description at the top.

## 3. First push

```sh
git add -A
git commit -m "bootstrap from project-template"
git push
```

Watch the first CI run: `gh run watch` (or visit Actions on the repo page). You should see `build` succeed on both macOS and Windows within ~2 minutes.

## 4. Code your feature

Replace the HTTP server stub in your entry-point file with your actual program. Commit + push as usual. Each push triggers the CI build.

## 5. Ship a release

```sh
git tag v0.1.0
git push --tags
```

CI will build both platforms, create a GitHub Release, and attach the binaries.

## What if my project isn't a long-running service?

If it's a CLI tool (runs, does a thing, exits), the install scripts don't apply. Just delete them:

```sh
rm -rf install/
```

...and remove the "Install as a background service" and "Uninstall the service" sections from README.md. Everything else still works.

## What if my project doesn't need a `--data-dir` flag?

The install scripts pass `--data-dir <path>` to the binary at startup. If you don't use that flag:

1. Delete the `--data-dir` block from both `install/macos/install.sh` and `install/windows/install.ps1` (the template has a comment marking it).
2. Remove the `<string>--data-dir</string>` / `<string>$DATA_DIR</string>` pair from the plist in the macOS script.

## Keeping the template in sync

If you improve CI, install scripts, or README conventions in a project, consider porting the change back to this template repo so future projects inherit the improvement. One PR to `project-template`, all future `--template` uses benefit.
