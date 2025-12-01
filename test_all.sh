#!/bin/bash

echo "=== RPN计算器完整测试 ==="
echo ""

# 1. 测试编译
echo "1. 测试编译..."
./compile.sh
if [ -f "./rpn_calc" ]; then
    echo "✓ 编译成功"
else
    echo "✗ 编译失败"
    exit 1
fi

echo ""

# 2. 测试交互模式
echo "2. 测试交互模式..."
echo "测试表达式: 1 2 + 3 + 7 7 * +"
echo "预期结果: 55"
echo ""

# 使用expect或here-document进行交互测试
echo "1 2 + 3 + 7 7 * +" | timeout 5 ./rpn_calc 2>&1 | grep -q "55" && echo "✓ 测试通过" || echo "✗ 测试失败"

echo ""

# 3. 测试批量模式
echo "3. 测试批量模式..."
./rpn_calc --batch test_batch.txt 2>&1 | head -20
echo ""

# 4. 测试错误处理
echo "4. 测试错误处理..."
echo "5 0 /" | timeout 3 ./rpn_calc 2>&1 | grep -q "除零错误" && echo "✓ 错误处理正常" || echo "✗ 错误处理异常"

echo ""
echo "=== 测试完成 ==="
