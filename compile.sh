#!/bin/bash

echo "=========================================="
echo "        RPN计算器编译脚本"
echo "=========================================="

# 检查g++是否安装
if ! command -v g++ &> /dev/null; then
    echo "错误: 未找到g++编译器"
    echo "请安装g++: sudo apt update && sudo apt install g++"
    exit 1
fi

echo "1. 编译RPN计算器..."
g++ -std=c++11 -o rpn_calc rpn_calc.cpp -lm

if [ $? -eq 0 ]; then
    echo "✓ 编译成功!"
    echo ""
    echo "生成的可执行文件: rpn_calc"
    echo ""
    echo "2. 使用方法:"
    echo "   ./rpn_calc                # 交互模式"
    echo "   ./rpn_calc --help         # 显示帮助"
    echo "   ./rpn_calc --batch 文件名 # 批量计算"
    echo ""
    echo "3. 测试计算器:"
    echo "   ./rpn_calc"
    echo "   然后输入: 1 2 + 3 + 7 7 * +"
    echo "   预期结果: 55"
else
    echo "✗ 编译失败!"
    exit 1
fi

# 设置可执行权限
chmod +x rpn_calc

echo "=========================================="
echo "编译完成!"
echo "=========================================="
