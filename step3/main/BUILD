load("@rules_cc//cc:cc_binary.bzl", "cc_binary")
load("@rules_cc//cc:cc_test.bzl", "cc_test")

# 依赖 //step3/lib:hello-greet：跨包 deps 要求对方用 visibility 显式放行
cc_binary(
    name = "hello-world",
    srcs = ["hello-world.cc"],
    deps = ["//step3/lib:hello-greet"],
)

cc_test(
    name = "hello_test",
    # size 决定默认超时与资源等级，顺便消除 step2 里的 "size is too big" 警告
    size = "small",
    srcs = ["hello_test.cpp"],
    deps = [
        "//step3/lib:hello-greet",
        "@googletest//:gtest",
        "@googletest//:gtest_main",
    ],
)
