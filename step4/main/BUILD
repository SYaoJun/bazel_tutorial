# 自定义 macro 定义在 //step4/lib:greetings.bzl，跨包 load 后调用
load("//step4/lib:greetings.bzl", "greetings")

# 一次展开为两个目标：hello-world（cc_binary）与 hello-world_test（cc_test）
greetings(
    name = "hello-world",
    srcs = ["hello-world.cc"],
    deps = ["//step4/lib:hello-greet"],
)
