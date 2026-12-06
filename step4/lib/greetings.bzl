"""可复用的 greeting 目标组合。

把 cc_binary 与配套的 cc_test 封装成一个 macro，
调用方只需给出名字、源文件和依赖，不必重复写两份规则。
"""

load("@rules_cc//cc:cc_binary.bzl", "cc_binary")
load("@rules_cc//cc:cc_test.bzl", "cc_test")

def greetings(name, srcs, deps = []):
    """生成 <name> 可执行目标与 <name>_test 测试目标。

    Args:
        name: 可执行目标名；测试目标自动命名为 name + "_test"。
        srcs: 可执行目标的源文件；测试源文件约定为 name + "_test.cpp"。
        deps: 两个目标共享的依赖列表。
    """
    cc_binary(
        name = name,
        srcs = srcs,
        deps = deps,
    )
    cc_test(
        name = name + "_test",
        size = "small",
        srcs = [name + "_test.cpp"],
        deps = deps + ["@googletest//:gtest_main"],
    )
