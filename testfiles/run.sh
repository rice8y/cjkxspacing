#!/bin/sh
# Copyright (C) 2026 Eito Yoneyama
# SPDX-License-Identifier: LPPL-1.3c-or-later
# Run the shared inputs directly, using pLaTeX as the reference.
set -eu
cd "$(dirname "$0")/.."
export TEXINPUTS=".:testfiles/support:${TEXINPUTS:-}"
out=${TEST_OUTPUT:-build/integration}
mkdir -p "$out"

run_test() {
  engine=$1
  job=$2
  shift 2
  if ! "$engine" -halt-on-error -interaction=nonstopmode -file-line-error \
      -jobname="$job" -output-directory="$out" "$@" > "$out/$job.stdout" 2>&1; then
    tail -n 30 "$out/$job.stdout"
    exit 1
  fi
  printf '%s (%s) ' "$job" "$engine"
  grep -a '^PASS:' "$out/$job.log"
}

run_test platex reference compat.tex
run_test pdflatex compat compat.tex
run_test pdflatex plain '\PassOptionsToPackage{noCJKpunct,noCJKspace}{bxcjkjatype}\input{compat.tex}'
run_test pdflatex environments environments.tex
run_test pdflatex bxjs bxjs.tex
run_test pdflatex bxjs bxjs.tex

check_commands() {
  run_test "$1" "$2" "$3\input{commands.tex}"
  run_test "$1" "$2" "$3\def\CheckResolved{1}\input{commands.tex}"
}

check_commands platex commands-reference ''
check_commands pdflatex commands ''
check_commands platex commands-reference-linked '\def\WithLinks{1}'
check_commands pdflatex commands-linked '\def\WithLinks{1}'
check_commands pdflatex commands-late '\def\WithLinks{1}\def\LateSpacing{1}'

run_test platex raised-reference raised-cites.tex
run_test pdflatex raised-default raised-cites.tex
run_test pdflatex raised-spaced '\def\Spaced{1}\input{raised-cites.tex}'

run_test pdflatex tikz tikz-nodes.tex
run_test pdflatex tikz-late '\def\LateSpacing{1}\input{tikz-nodes.tex}'
