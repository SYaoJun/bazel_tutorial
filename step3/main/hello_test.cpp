#include "step3/lib/hello-greet.h"

#include "gtest/gtest.h"

TEST(GetGreet, DefaultWorld) {
    EXPECT_EQ(get_greet("world"), "Hello, world");
}

TEST(GetGreet, Named) {
    EXPECT_EQ(get_greet("Bazel"), "Hello, Bazel");
}
