# Bazel 9 起 C++ 规则不在内置规则集中，需从 @rules_cc 显式 load
load("@rules_cc//cc:cc_library.bzl", "cc_library")

cc_library(
    name = "hello-greet",
    # srcs 参与编译；hdrs 是对外暴露的头文件，会传给依赖方的编译
    srcs = ["hello-greet.cc"],
    hdrs = ["hello-greet.h"],
    # 包内 target 默认 private，这里显式放行 step3/main 才能被 deps 引用
    visibility = ["//step3/main:__pkg__"],
)
