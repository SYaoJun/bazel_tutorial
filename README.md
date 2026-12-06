## Bazel 
- A good build tool
- Bazel 9.1.0（版本锁定见 `.bazelversion`，依赖由 `MODULE.bazel` 的 Bzlmod 管理）
- 教学分支：`master`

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
### 第三步：拆库与跨包依赖
将问候逻辑拆成独立 `cc_library`，学习 `hdrs`、`visibility` 与跨包 `deps`。
```
# 运行（可传名字参数）
bazel run //step3/main:hello-world
bazel run //step3/main:hello-world -- Bazel
# 运行单测
bazel test //step3/main:hello_test
```
### 第四步：可配置构建
用 `select` + `config_setting` 按配置切换实现，`.bazelrc` 封装出 `--config=step4-en`，
`greetings.bzl` 演示自定义 macro。
```
# 默认中文
bazel run //step4/main:hello-world
# 英文（.bazelrc 中的 --config=step4-en）
bazel run --config=step4-en //step4/main:hello-world
# 两种配置下分别跑单测
bazel test //step4/main:hello-world_test
bazel test --config=step4-en //step4/main:hello-world_test
```
### 一键执行
```
./run.sh 1   # 第一步
./run.sh 2   # 第二步
./run.sh 3   # 第三步
./run.sh 4   # 第四步
```