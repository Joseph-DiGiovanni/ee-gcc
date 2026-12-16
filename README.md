# ee-gcc

C and C++ compilers for the PlayStation 2 Emotion Engine (MIPS R5900, target `ee`), as shipped
with the console's development tools in 1999–2001, built from GCC.

This branch holds only this file and the licence. Each of the other branches builds one
release and builds the way GCC of that time did: `configure`, `make`, `make install` from a
build directory.

## Branches

| Branch | Release | Based on | Host | Installs |
|---|---|---|---|---|
| `gcc-991111b` | GNU 2.9-ee-991111b | egcs mainline of 1999-03-15 (`70c532b51d8`) | Windows (or Linux, `--enable-win32-compat`) | `bin/ee-gcc`, `ee-g++`, `ee-c++`, `ee-c++filt`; `lib/gcc-lib/ee/2.9-ee-991111/{cpp,cc1,cc1plus,specs}` |
| `gcc-991111-01` | GNU 2.9-ee-991111-01 | the same | Linux | `bin/ee-gcc`, `ee-g++`, `ee-c++`, `ee-c++filt`; `lib/gcc-lib/ee/2.9-ee-991111-01/{cpp,cc1,cc1plus}` |
| `gcc-sn-1.14` | SN Systems' GCC 2.95.3 SN BUILD 1.14 | GCC 2.95.3 release (`7f236610e99`) | Windows (or Linux, `--enable-win32-compat`) | `lib/gcc-lib/ee/2.95.3/{cpp,cc1,cc1plus}` |
| `gcc-sn-1.36` | SN Systems' GCC 2.95.3 SN BUILD 1.36 | `gcc-sn-1.14` | Windows (or Linux, `--enable-win32-compat`) | `lib/gcc-lib/ee/2.95.3/{cpp,cc1,cc1plus}` |

Programs for Windows hosts get `.exe` names. The `gcc-991111b` and `gcc-991111-01` branches also
install `lib/libiberty.a` and manual pages. The 2.9-ee-991111-01 driver has its specs built in,
so that release installs no `specs` file.

The SN releases are compilers only; SN shipped no driver of its own. A driver for them is built
from `gcc-991111b` with `--with-driver-version=2.95.3` (below).

The assembler that goes with these compilers is in
[ee-binutils](https://github.com/Joseph-DiGiovanni/ee-binutils).

### How the branches relate

Each box is a run of commits; a box named after a branch ends at its tip and names the
release it builds.

```mermaid
flowchart TD
  egcs["<b>master</b><br>egcs<br>1999-03-15"]
  trunk["ee target"]
  b["<b>gcc-991111b</b><br>2.9-ee-991111b"]
  o1["<b>gcc-991111-01</b><br>2.9-ee-991111-01"]
  rel["GCC 2.95.3 release<br>2001-03-16"]
  s114["<b>gcc-sn-1.14</b><br>SN BUILD 1.14"]
  s136["<b>gcc-sn-1.36</b><br>SN BUILD 1.36"]
  egcs --> trunk
  egcs --> rel
  trunk --> b
  trunk --> o1
  rel --> s114
  s114 --> s136
```

- `gcc-991111b` and `gcc-991111-01` share 58 commits on the egcs mainline of 1999-03-15:
  the ee target, the R5900 and live range splitting. `gcc-991111b` adds its version, the
  Windows build, `--enable-win32-compat`, VU0 registers and tests; `gcc-991111-01` adds its
  version, the divide nops and tests.
- The SN branches start from the GCC 2.95.3 release, which descends from the same mainline
  commit. `gcc-sn-1.14` adds SN BUILD 1.14, and `gcc-sn-1.36` adds SN BUILD 1.36 on top of
  it.

## Requirements

- GCC (any current version) able to build 32-bit x86 programs: `gcc -m32` with 32-bit C
  library development files.
- For Windows programs: the MinGW-w64 cross tools for i686 (`i686-w64-mingw32-gcc`, `-ar`,
  `-ranlib`, ...) on `PATH`. The programs run on Windows, or on Linux under a Win32 loader
  such as [wibo](https://github.com/decompals/wibo) or Wine. Under wibo they need one that
  starts each thread with an empty exception-handler chain, as Windows does (wibo 1.2.0 does
  not; the `teb-exception-list` branch of
  [Joseph-DiGiovanni/wibo](https://github.com/Joseph-DiGiovanni/wibo) does).

## Building

Every branch builds from a directory named `build` inside the source tree, with `configure`
run as `../configure` (some messages name the compiler's sources relative to the build
directory, `../../gcc/toplev.c`). `contrib/gcc_update --touch` after a checkout gives the
generated files their proper time stamps, so that `make` does not try to regenerate them.
`PREFIX` is where `make install` puts the programs; the releases were configured with
`--prefix=/usr/local/sce/ee/gcc`. The installed programs find each other relative to their own
location, so the tree can be moved.

### `gcc-991111b`, `gcc-sn-1.14`, `gcc-sn-1.36`

Windows programs, as the originals were (a Canadian cross: built on Linux, running on Windows,
compiling for the EE):

```sh
git clone -b gcc-991111b https://github.com/Joseph-DiGiovanni/ee-gcc.git ee-gcc
cd ee-gcc
contrib/gcc_update --touch
mkdir build && cd build
../configure --build=i686-pc-linux-gnu --host=i686-w64-mingw32 --target=ee --prefix=PREFIX
make
make install
```

Native Linux programs that behave like the Windows ones (Windows structure layout, libiberty's
obstack, CR LF text files, the Windows C library's number formatting):

```sh
CC="gcc -m32" ../configure --host=i686-pc-linux-gnu --target=ee --enable-win32-compat --prefix=PREFIX
```

For the SN releases, clone `-b gcc-sn-1.14` or `-b gcc-sn-1.36`; the commands are the
same.

### A driver for SN's 2.95.3

On `gcc-991111b`, `--with-driver-version=2.95.3` builds the 2.9-ee-991111b driver alone, set up
to run the compilers of GCC 2.95.3: it installs only `bin/ee-gcc` and
`lib/gcc-lib/ee/2.95.3/specs`. Install it and one of the SN releases into the same `PREFIX`, in
either order, for a complete 2.95.3 tool chain:

```sh
../configure --build=i686-pc-linux-gnu --host=i686-w64-mingw32 --target=ee \
  --with-driver-version=2.95.3 --prefix=PREFIX
make
make install
```

### `gcc-991111-01`

```sh
git clone -b gcc-991111-01 https://github.com/Joseph-DiGiovanni/ee-gcc.git ee-gcc
cd ee-gcc
contrib/gcc_update --touch
mkdir build && cd build
CC="gcc -m32" ../configure --host=i686-pc-linux-gnu --target=ee --prefix=PREFIX
make
make install
```

## Tests

Each branch has a testsuite in `gcc/testsuite/ee/`. It runs the native Linux programs
(`--enable-win32-compat` builds of `gcc-991111b` and the SN releases) after `make install`:

```sh
make -C build/gcc check-ee
```

## Licence

GCC is free software, distributed under the GNU General Public License, version 2 or later
([COPYING](COPYING)); its libraries under the GNU Library General Public License
([COPYING.LIB](COPYING.LIB)). Both files are copied from the `master` branch.
