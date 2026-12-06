#include <iostream>
#include <string>

// Bazel 以 workspace 根目录作为 include 根，因此这里写完整包路径
#include "step3/lib/hello-greet.h"

int main(int argc, char** argv) {
    std::string who = "world";
    if (argc > 1) {
        who = argv[1];
    }
    std::cout << get_greet(who) << std::endl;
    return 0;
}
