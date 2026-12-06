#!/usr/bin/env bash
# Bazel C++ 教程两步走入口
# 用法: ./run.sh <1|2>
#   1  第一步：构建并运行 hello-world
#   2  第二步：运行单元测试并运行 hello-world

set -euo pipefail

# 切换到脚本所在目录，保证从任意路径调用都能定位到 workspace
cd "$(dirname "$0")"

usage() {
    echo "用法: $0 <1|2>" >&2
    echo "  1  第一步：输出 hello world" >&2
    echo "  2  第二步：加上单元测试（GoogleTest）" >&2
    exit 2
}

if [[ $# -ne 1 ]]; then
    usage
fi

case "$1" in
    1)
        echo "==> 第一步：输出 hello world"
        bazel build //step1/main:hello-world
        bazel run //step1/main:hello-world
        ;;
    2)
        echo "==> 第二步：加上单元测试（GoogleTest）"
        bazel test //step2/main:hello_test
        bazel run //step2/main:hello-world
        ;;
    *)
        echo "错误: 未知步骤 '$1'" >&2
        usage
        ;;
esac
