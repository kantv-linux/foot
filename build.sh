#!/usr/bin/env bash
#
# build.sh — host 原生构建 foot（开发测试用）
#
#   ./build.sh        配置（首次）+ 增量构建
#   ./build.sh clean  删除构建目录 bld/
#
set -euo pipefail

cd "$(dirname "$0")"

case "${1:-}" in
    clean)
        rm -rf bld
        echo "removed $(pwd)/bld"
        exit 0
        ;;
    "") ;;
    *)
        echo "usage: $0 [clean]" >&2
        exit 1
        ;;
esac

export PATH="/usr/bin:/usr/sbin:/bin:/sbin:${PATH}"

if [ ! -f bld/build.ninja ]; then
    meson setup bld \
        --wrap-mode=nodownload \
        -Ddocs=disabled \
        -Dtests=false \
        -Dgrapheme-clustering=disabled \
        -Dutmp-backend=none \
        -Dime=true \
        -Dthemes=false \
        -Dterminfo=disabled \
        -Db_pie=false
fi

ninja -C bld

echo
echo "built: $(pwd)/bld/foot"
echo "run:   $(pwd)/bld/foot"
