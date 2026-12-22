# Project name: structio.dart

_The motivation was to learn Dart by doing a project that would be at least somehow useful to the society of Web developers and beyond..._

---

### How to use

> **Prerequisites**: your current active terminal (I use Git Bash for Windows toolchain) shows `structio.dart` as the currrent working directory, then simply run the following command on the terminal, as follows: 

```bash

dart bin/main.dart > dump.txt`;

# the "> dump.txt" part coming after dart command itself is solely optional: it simply redirects stream to file (note: file name itself is totally arbitrary choice)

```

---

### Ignoring directories

- Directories named `.git` are always omitted from the hierarchy.
- To ignore additional directories, add a `.structiognore` file to the project root. Put one directory name or exact project-relative directory path on each line. Directory names match at any depth; paths match exactly.
- Blank lines and lines beginning with `#` are ignored. Wildcards and negation are not supported.

---

> Made with ♥ by [**projektorius96**](https://github.com/projektorius96)
