#ifndef STEP4_LIB_HELLO_GREET_H_
#define STEP4_LIB_HELLO_GREET_H_

#include <string>

// 返回针对 who 的问候语，具体措辞由构建配置（select）决定：
// 默认中文，--define lang=en 时为英文。
std::string get_greet(const std::string& who);

#endif  // STEP4_LIB_HELLO_GREET_H_
