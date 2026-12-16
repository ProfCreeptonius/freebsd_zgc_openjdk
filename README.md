# What is this repo?

This repo is a fork of `freebsd/openjdk` with implemented support for huge pages and the ZGC garbage collector. The work is in the branch zgc-jdk25u-freebsd.

# Usage

The build dependencies are the same as the port dependencies, so make sure to first install an openjdk from pkg. Then run `configure-jdk.sh` and `build-jdk.sh`.

## AI usage disclosure

AI was used for used for tests, prototypes, for double-checking my code and as a "search engine" for documentation, where manpages were ambiguous.

All of the code in this repository is hand-written and additionally hand-verified by me. None of the AI-generated prototype or test code is part of this repository.

# Welcome to OpenJDK 25 Updates!

The JDK 25 Updates project uses two GitHub repositories.
Updates are continuously developed in the repository [jdk25u-dev](https://github.com/openjdk/jdk25u-dev). This is the repository usually targeted by contributors.
The [jdk25u](https://github.com/openjdk/jdk25u) repository is used for rampdown of the update releases of jdk25u and only accepts critical changes that must make the next release during rampdown. (You probably do not want to target jdk25u).

For more OpenJDK 25 updates specific information such as timelines and contribution guidelines see the [project wiki page](https://wiki.openjdk.org/display/JDKUpdates/JDK+25u/).


For build instructions please see the
[online documentation](https://openjdk.org/groups/build/doc/building.html),
or either of these files:

- [doc/building.html](doc/building.html) (html version)
- [doc/building.md](doc/building.md) (markdown version)

See <https://openjdk.org/> for more information about the OpenJDK
Community and the JDK and see <https://bugs.openjdk.org> for JDK issue
tracking.
