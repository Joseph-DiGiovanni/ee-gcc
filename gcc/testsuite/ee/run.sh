#!/bin/sh
# Run the regression tests of the ee cpp, cc1 and cc1plus.
#
# Usage: gcc/testsuite/ee/run.sh [-u] [-k] BINDIR [PATTERN...]
#   BINDIR   PREFIX/lib/gcc-lib/ee/2.95.3, holding cpp, cc1 and cc1plus
#            as `make install' installs them from a tree configured on
#            i686 GNU/Linux with --target=ee --enable-win32-compat
#            (`make check-ee' in the gcc directory of the build
#            passes it)
#   PATTERN  run only the tests whose path contains one of these strings
#   -u       write the expected results from BINDIR's programs instead of
#            comparing with them
#   -k       keep the scratch directory of each failing test
#
# Each test is DIR/NAME.c, DIR naming the program it runs: cpp, cc1 or
# cc1plus.  A line `ARGS: ...' in the test (up to `*/' or the end of the
# line) gives the options before the input name; without one the options
# are none for cpp and `-quiet -O2 -G0' for the compilers.  The compilers
# read the input as BINDIR's cpp preprocesses it, with -lang-c++ for
# cc1plus.  DIR/NAME.out holds the expected output file and DIR/NAME.log
# the expected messages followed by the exit status.  Each test runs in a
# scratch directory holding a copy of its input, so that file names in
# the results do not depend on where the tree is; the stab naming that
# directory in -g output reads `DIR/', and so does the directory in the
# name of the data file of -fprofile-arcs.  A line `DUMPS: SUFFIX...'
# in a compiler test names -d dump files (INPUT.SUFFIX) that follow the
# output file in DIR/NAME.out, each after a line `=== SUFFIX'.  The six
# characters that make the names of global constructors, destructors
# and frame tables unique (`_GLOBAL_$I$NAME.ii' and six more) read
# `@@@@@@'.
set -e
update=
keep=
while :; do
  case $1 in
    -u) update=yes; shift ;;
    -k) keep=yes; shift ;;
    *) break ;;
  esac
done
if [ $# -lt 1 ]; then
  sed -n '3,11s/^# \{0,1\}//p' "$0" >&2
  exit 2
fi
BINDIR=$(cd "$1" && pwd)
shift
TESTS=$(cd "$(dirname "$0")" && pwd)
SCRATCH=$(mktemp -d "${TMPDIR:-/tmp}/ee-tests.XXXXXX")
pass=0
fail=0

selected() {
  [ $# -eq 1 ] && return 0
  sel=$1
  shift
  for p; do
    case $sel in *"$p"*) return 0 ;; esac
  done
  return 1
}

for t in "$TESTS"/cpp/*.c "$TESTS"/cc1/*.c "$TESTS"/cc1plus/*.c; do
  prog=$(basename "$(dirname "$t")")
  name=$(basename "$t" .c)
  rel=$prog/$name.c
  selected "$rel" "$@" || continue
  if grep -q 'ARGS:' "$t"; then
    args=$(sed -n 's/.*ARGS:\(.*\)/\1/p' "$t" | head -n 1 | sed 's|\*/.*||')
  elif [ "$prog" = cpp ]; then
    args=
  else
    args="-quiet -O2 -G0"
  fi
  dir=$SCRATCH/$prog-$name
  mkdir "$dir"
  cp "$t" "$dir/"
  set +e
  if [ "$prog" = cpp ]; then
    (cd "$dir" && set -f && "$BINDIR/cpp" $args "$name.c" out.i) \
      > "$dir/log" 2>&1
    status=$?
  else
    case $prog in
      cc1) input=$name.i lang= ;;
      *) input=$name.ii lang=-lang-c++ ;;
    esac
    if (cd "$dir" && "$BINDIR/cpp" $lang "$name.c" "$input") \
         > "$dir/cpp.log" 2>&1; then
      (cd "$dir" && set -f && "$BINDIR/$prog" $args "$input" -o out.s) \
        > "$dir/log" 2>&1
      status=$?
    else
      echo "ERROR: $rel: cpp failed"
      fail=$((fail + 1))
      set -e
      continue
    fi
  fi
  set -e
  echo "exit $status" >> "$dir/log"
  if [ "$prog" = cpp ]; then out=$dir/out.i; else out=$dir/out.s; fi
  if [ -f "$out" ]; then
    if [ "$prog" != cpp ]; then
      sed -i "s|^\.stabs \"$dir/\",100,|.stabs \"DIR/\",100,|" "$out"
      # The data file name after $LPBX1, in one or more pieces.
      awk -v name="$name" '
        skip && /^\t\.ascii\t/ { next }
        skip { printf "\t.ascii\t\"DIR/%s.da\\000\"%s\n", name, cr; skip = 0 }
        { print }
        /^\$LPBX1:\r?$/ { skip = 1; cr = /\r$/ ? "\r" : "" }
      ' "$out" > "$out.tmp"
      mv "$out.tmp" "$out"
    fi
  else
    : > "$out"
  fi
  if [ "$prog" != cpp ]; then
    dumps=$(sed -n 's/.*DUMPS:\(.*\)/\1/p' "$t" | head -n 1 | sed 's|\*/.*||')
    for d in $dumps; do
      printf '\n=== %s\n' "$d" >> "$out"
      if [ -f "$dir/$input.$d" ]; then
        tr -d '\r' < "$dir/$input.$d" >> "$out"
      else
        echo "(none)" >> "$out"
      fi
    done
    # The six characters follow the name of the test or of its input,
    # with `_' for `-'.
    base=$(echo "$name" | tr - _)
    sed -i -E "s/(_GLOBAL_\\\$[A-Z]\\\$[^[:space:],\"()]*$base\\.(c|${input##*.}))[A-Za-z0-9]{6}/\\1@@@@@@/g" "$out"
  fi
  if [ -n "$update" ]; then
    cp "$out" "$TESTS/$prog/$name.out"
    cp "$dir/log" "$TESTS/$prog/$name.log"
    rm -rf "$dir"
    pass=$((pass + 1))
  elif cmp -s "$out" "$TESTS/$prog/$name.out" \
       && cmp -s "$dir/log" "$TESTS/$prog/$name.log"; then
    rm -rf "$dir"
    pass=$((pass + 1))
  else
    what=
    cmp -s "$out" "$TESTS/$prog/$name.out" || what="output"
    cmp -s "$dir/log" "$TESTS/$prog/$name.log" || what="$what${what:+, }messages"
    echo "FAIL: $rel ($what)${keep:+ $dir}"
    [ -n "$keep" ] || rm -rf "$dir"
    fail=$((fail + 1))
  fi
done

[ -n "$keep" ] && [ "$fail" -gt 0 ] || rm -rf "$SCRATCH"
if [ -n "$update" ]; then
  echo "wrote the results of $pass tests"
else
  echo "$pass passed, $fail failed"
fi
[ "$fail" -eq 0 ]
