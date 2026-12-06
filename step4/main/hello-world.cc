#include <iostream>
#include <string>

#include "step4/lib/hello-greet.h"

int main(int argc, char** argv) {
    std::string who = "world";
    if (argc > 1) {
        who = argv[1];
    }
    std::cout << get_greet(who) << std::endl;
    return 0;
}
