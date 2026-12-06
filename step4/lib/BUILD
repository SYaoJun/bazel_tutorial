load("@rules_cc//cc:cc_library.bzl", "cc_library")

# 匹配命令行上的 --define lang=en，供下面的 select 使用
config_setting(
    name = "en",
    define_values = {"lang": "en"},
)

cc_library(
    name = "hello-greet",
    # select 在分析阶段根据构建配置挑选实现：
    #   默认          -> greet_zh.cc（中文）
    #   --define lang=en -> greet_en.cc（英文）
    srcs = select({
        ":en": ["greet_en.cc"],
        "//conditions:default": ["greet_zh.cc"],
    }),
    hdrs = ["hello-greet.h"],
    visibility = ["//step4/main:__pkg__"],
)
