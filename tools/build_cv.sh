#!/usr/bin/env bash
# Builds both resume PDFs from docs/cv.
#   tools/build_cv.sh                  public build, no phone   -> assets/cv/
#   CV_PHONE="+52 ..." tools/build_cv.sh [out_dir]
#                                      private build with phone -> out_dir
# The private output must stay outside this repository: the repo and the site are public.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
readonly REPO_ROOT
readonly SOURCE_DIR="$REPO_ROOT/docs/cv"
readonly PUBLIC_DIR="$REPO_ROOT/assets/cv"
readonly DEFAULT_PRIVATE_DIR="$HOME/Documents/cv-private"
readonly CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/cv-build"

variant="public"
out_dir="$PUBLIC_DIR"
pretex=()
if [[ -n "${CV_PHONE:-}" ]]; then
  variant="private"
  out_dir="$(realpath -m "${1:-$DEFAULT_PRIVATE_DIR}")"
  pretex=(-usepretex="\\def\\cvphone{$CV_PHONE}")
  if [[ "$out_dir/" == "$REPO_ROOT/"* ]]; then
    echo "error: the private build must be written outside $REPO_ROOT" >&2
    exit 1
  fi
fi

# One build directory per variant, kept between runs; -g rebuilds even when only CV_PHONE changed.
readonly build_dir="$CACHE_DIR/$variant"
mkdir -p "$build_dir" "$out_dir"

cd "$SOURCE_DIR"
latexmk -pdf -g -silent -interaction=nonstopmode -halt-on-error \
  -outdir="$build_dir" "${pretex[@]}" cv_chaparro.tex cv_chaparro_backend.tex

cp "$build_dir/cv_chaparro.pdf" "$out_dir/jose-chaparro-cv.pdf"
cp "$build_dir/cv_chaparro_backend.pdf" "$out_dir/jose-chaparro-cv-backend.pdf"
echo "wrote $variant resumes to $out_dir"
