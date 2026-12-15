#!/bin/sh
# Regression tests of the ee compilers of 2.9-ee-991111b.
#
# Usage: gcc/testsuite/ee/run.sh [--update] PREFIX
#        make check-ee (in the gcc directory of the build)
#
# PREFIX is where `make install' put the compilers: build them as native
# i686 Linux programs that behave as the Win32 ones, from a build
# directory in the source tree, and install them:
#
#   contrib/gcc_update --touch
#   mkdir build && cd build
#   CC="gcc -m32" ../configure --host=i686-pc-linux-gnu --target=ee \
#     --enable-win32-compat --prefix=PREFIX
#   make && make install
#
# Every *.c and *.cc file of this directory is preprocessed with
# PREFIX/lib/gcc-lib/ee/2.9-ee-991111/cpp and compiled with the cc1 or
# cc1plus there; the assembly (NAME.s), the messages (NAME.err, kept
# only when not empty) and the dumps that -d options write (NAME.SUFFIX)
# are compared with the expected ones in the directory `expected' next
# to this script.  A test whose first line is `/* FLAGS: ... */' or
# `// FLAGS: ...' is compiled with those flags instead of -O2 -G0.  With
# -g the stab that names the working directory is compared as `DIR/'.
#
# --update writes the expected output instead of comparing it.  The
# exit status is 1 if a test failed.
set -e
UPDATE=
if [ "$1" = --update ]; then
  UPDATE=1
  shift
fi
if [ $# -ne 1 ]; then
  echo "usage: $0 [--update] PREFIX" >&2
  exit 2
fi
PREFIX=$(cd "$1" && pwd)
TESTS=$(cd "$(dirname "$0")" && pwd)
LIB=$PREFIX/lib/gcc-lib/ee/2.9-ee-991111
EXPECTED=$TESTS/expected
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

pass=0
fail=0
[ -z "$UPDATE" ] || mkdir -p "$EXPECTED"
for src in "$TESTS"/*.c "$TESTS"/*.cc; do
  name=${src##*/}
  base=${name%.*}
  case $name in
    *.cc) cc1=cc1plus i=$base.ii lang="-lang-c++ -D__cplusplus -D__GNUG__=2" ;;
    *) cc1=cc1 i=$base.i lang= ;;
  esac
  line=$(head -n 1 "$src")
  case $line in
    *FLAGS:*) flags=${line#*FLAGS:} flags=${flags%\*/} ;;
    *) flags="-O2 -G0" ;;
  esac

  rm -f "$WORK/$base.s" "$WORK/$base.err"
  if ! (cd "$TESTS" &&
        "$LIB/cpp" -D__GNUC__=2 -D__GNUC_MINOR__=9 $lang "$name" "$WORK/$i"); then
    echo "FAIL: $name (cpp)"
    fail=$((fail + 1))
    continue
  fi
  status=0
  (cd "$WORK" && "$LIB/$cc1" -quiet $flags "$i" -o "$base.s" 2> "$base.err") ||
    status=$?
  [ "$status" = 0 ] || echo "exit status $status" >> "$WORK/$base.err"
  [ -f "$WORK/$base.s" ] || : > "$WORK/$base.s"
  sed 's|^\.stabs "[^"]*/",100,|.stabs "DIR/",100,|' "$WORK/$base.s" \
    > "$WORK/$base.s.tmp"
  mv "$WORK/$base.s.tmp" "$WORK/$base.s"
  [ -s "$WORK/$base.err" ] || rm -f "$WORK/$base.err"
  for dump in "$WORK/$i".*; do
    [ ! -f "$dump" ] || mv "$dump" "$WORK/$base.${dump##*/$i.}"
  done
  rm -f "$WORK/$i"

  if [ -n "$UPDATE" ]; then
    rm -f "$EXPECTED/$base".*
    cp "$WORK/$base".* "$EXPECTED/"
    continue
  fi
  ok=1
  for f in "$WORK/$base".* "$EXPECTED/$base".*; do
    f=${f##*/}
    cmp -s "$WORK/$f" "$EXPECTED/$f" 2> /dev/null || ok=
  done
  if [ -n "$ok" ]; then
    pass=$((pass + 1))
  else
    echo "FAIL: $name"
    fail=$((fail + 1))
  fi
done
[ -n "$UPDATE" ] && exit 0
echo "$pass passed, $fail failed"
[ "$fail" = 0 ]
