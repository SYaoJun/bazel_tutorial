# 从 @rules_cc 载入 cc_binary 规则：Bazel 9 起 C++ 规则已移出内置规则集，必须显式 load
load("@rules_cc//cc:cc_binary.bzl", "cc_binary")
# 从 @rules_cc 载入 cc_test 规则：负责编译测试并在沙箱中执行
load("@rules_cc//cc:cc_test.bzl", "cc_test")
# 以下为可执行程序目标，对应 bazel build / bazel run //step2/main:hello-world
cc_binary(
    # 目标名称，即 //step2/main:hello-world 中冒号后面的部分
    name = "hello-world",
    # 参与编译的源文件列表，hello-world.cc 中含有 main 函数
    srcs = ["hello-world.cc"],
)  # cc_binary 目标定义结束
# 以下为单元测试目标，对应 bazel test //step2/main:hello_test
cc_test(
    # 目标名称，测试结果会以 //step2/main:hello_test 的 PASSED/FAILED 形式输出
    name = "hello_test",
    # 测试代码源文件，内含 TEST(S, B) 测试用例
    srcs = ["hello_test.cpp"],
    # 依赖列表：gtest 提供测试框架宏，gtest_main 提供默认 main 函数
    deps = [
        # GoogleTest 核心库，提供 TEST、EXPECT_EQ 等宏
        "@googletest//:gtest",
        # 提供默认 main 函数，因此 hello_test.cpp 无需自己写 main
        "@googletest//:gtest_main",
    ],  # deps 依赖列表结束
)  # cc_test 目标定义结束
