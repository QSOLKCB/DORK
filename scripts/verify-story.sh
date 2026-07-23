#!/usr/bin/env sh
set -eu

story_file=${1:-build/dork1.z3}

if [ ! -f "$story_file" ]; then
    echo "DORK verification failed: missing story file: $story_file" >&2
    exit 1
fi

story_size=$(wc -c < "$story_file")
story_version=$(od -An -tu1 -N1 "$story_file" | tr -d ' ')

if [ "$story_size" -lt 64 ]; then
    echo "DORK verification failed: story file is smaller than a Z-machine header" >&2
    exit 1
fi

if [ "$story_version" != "3" ]; then
    echo "DORK verification failed: expected Z-machine version 3, got $story_version" >&2
    exit 1
fi

echo "DORK story verified: Z-machine v3, $story_size bytes"
