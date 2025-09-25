#!/bin/bash
# Ensures eigensoft finds libgsl.so.25 even if only libgsl.so.27 is present

cd "$CONDA_PREFIX/lib" || exit 0

if [ -f libgsl.so.27 ] && [ ! -f libgsl.so.25 ]; then
    echo "✔ Creating symlink libgsl.so.25 -> libgsl.so.27"
    ln -s libgsl.so.27 libgsl.so.25
fi

