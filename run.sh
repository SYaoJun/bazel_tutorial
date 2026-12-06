#!/usr/bin/env bash
# Bazel C++ 教程四步走入口
# 用法: ./run.sh <1|2|3|4>
#   1  第一步：构建并运行 hello-world
#   2  第二步：运行单元测试并运行 hello-world
#   3  第三步：拆库与跨包依赖
#   4  第四步：可配置构建（select + .bazelrc）

set -euo pipefail

# 切换到脚本所在目录，保证从任意路径调用都能定位到 workspace
cd "$(dirname "$0")"

usage() {
    echo "用法: $0 <1|2|3|4>" >&2
    echo "  1  第一步：输出 hello world" >&2
    echo "  2  第二步：加上单元测试（GoogleTest）" >&2
    echo "  3  第三步：拆库与跨包依赖（cc_library + visibility）" >&2
    echo "  4  第四步：可配置构建（select + .bazelrc）" >&2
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
    3)
        echo "==> 第三步：拆库与跨包依赖（cc_library + visibility）"
        bazel build //step3/main:hello-world
        bazel run //step3/main:hello-world
        # 传参版本：bazel run //step3/main:hello-world -- Bazel
        bazel test //step3/main:hello_test
        ;;
    4)
        echo "==> 第四步：可配置构建（select + .bazelrc）"
        echo "-- 默认配置（中文）"
        bazel run //step4/main:hello-world
        echo "-- --config=step4-en（英文）"
        bazel run --config=step4-en //step4/main:hello-world
        echo "-- 两种配置下分别跑单测"
        bazel test //step4/main:hello-world_test
        bazel test --config=step4-en //step4/main:hello-world_test
        ;;
    *)
        echo "错误: 未知步骤 '$1'" >&2
        usage
        ;;
esac
