# structio.dart

### Utility activation on a local machine

#### Windows OS

> **NOTE:** make sure you have set up the PATH on your machine (refer to [dart.dev/docs](https://dart.dev/tools/dart-install#add-installed-tools-to-your-path) for instructions)!

Once PATH is set up, run the following commands on your active Powershell session:

```dart
dart install "structio@{path: '$((Get-Location).Path -replace '\\', '/')'}"
```
Now, running `structio` should be sufficient, however if you found yourself difficult copy-pasting the print from standard output, you can always redirect with `cmd` command from the very same Powershell session, for an example:

```cmd
cmd /k "structio > project_hierarchy.txt"
```

Have fun!💻

### Ignoring directories (examples)

Create `.structiognore` in the directory where you're planning to run installed (activated) `structio`. Choose or combine the rules below:

> **NOTE:** _Directories named `.git` are always ignored by default!_

#### Dart project

```text
# Dart tooling and generated output
.dart_tool
build
```

Both directory names are ignored at any depth.

#### Web project

```text
# Dependencies and build output
node_modules
dist
coverage
```

These directories are omitted wherever they appear in the tree.

#### Ignore one specific directory

```text
# Ignore generated API code, but keep other generated directories
lib/generated
```

This ignores only `lib/generated`; a directory such as `test/generated` remains visible.

#### Capabilities

- Rules apply to directories, not individual files.
- Blank lines and lines beginning with `#` are ignored.
- **Wildcards and negation are not supported**.

---

> Made with ♥ by [**gaucho96**](https://github.com/gaucho96)
