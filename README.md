## Bazel 
- A good build tool
- Bazel 9.1.0（版本锁定见 `.bazelversion`，依赖由 `MODULE.bazel` 的 Bzlmod 管理）

## Get Started
1. BUILD
2. WORKSPACE
## Java
```
bazel run runner
```
## C++
### 第一步：输出 hello world
```
# 编译
bazel build //step1/main:hello-world
# 编译+运行
bazel run //step1/main:hello-world
```
### 第二步：加上单元测试（GoogleTest）
```
# 运行单元测试
bazel test //step2/main:hello_test
# 单测包里的可执行程序同样可运行
bazel run //step2/main:hello-world
```