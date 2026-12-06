#include <string>

#include "gtest/gtest.h"
#include "step4/lib/hello-greet.h"

// select 会随 --define lang=en 切换实现，因此断言不写死具体措辞，
// 只检查问候语包含传入的名字，保证默认与英文两种配置下测试都成立。
TEST(GetGreet, ContainsName) {
    EXPECT_NE(get_greet("world").find("world"), std::string::npos);
}

TEST(GetGreet, NotEmpty) {
    EXPECT_FALSE(get_greet("Bazel").empty());
}
