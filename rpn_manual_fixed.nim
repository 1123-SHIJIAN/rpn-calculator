# 修复 nimib API 变化问题
# 正确的用法：通过 nbConfig 设置输出路径，nbSave 无参数

import nimib

# 初始化文档并配置输出路径
nbInit
nbConfig.outputPath = "rpn_manual.html"  # 设置输出文件路径

# 文档内容
nbText: """
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RPN计算器使用手册</title>
    <style>
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            line-height: 1.6;
            max-width: 900px;
            margin: 0 auto;
            padding: 20px;
            color: #333;
            background: #f9fafb;
        }
        .container {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }
        h2 {
            color: #2980b9;
            margin-top: 30px;
        }
        .code {
            background: #f8f9fa;
            border-left: 4px solid #3498db;
            padding: 15px;
            margin: 15px 0;
            font-family: 'Courier New', monospace;
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        th {
            background-color: #3498db;
            color: white;
        }
        .note {
            background: #e8f4f8;
            border-left: 4px solid #3498db;
            padding: 15px;
            margin: 15px 0;
        }
        .warning {
            background: #fef3c7;
            border-left: 4px solid #f59e0b;
            padding: 15px;
            margin: 15px 0;
        }
        .success {
            background: #d1fae5;
            border-left: 4px solid #10b981;
            padding: 15px;
            margin: 15px 0;
        }
        .footer {
            text-align: center;
            margin-top: 40px;
            padding: 20px;
            color: #666;
            border-top: 1px solid #eee;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>RPN计算器使用手册</h1>
        <p><strong>逆波兰表示法计算器 - C++实现</strong></p>
        <p><strong>作者：</strong>学生姓名 | <strong>日期：</strong>2025年09月30日</p>
"""

# 1. 安装和编译指南
nbText: """
        <h2>1. 安装和编译指南</h2>
        
        <h3>1.1 系统要求</h3>
        <ul>
            <li>Ubuntu 18.04 或更高版本</li>
            <li>GCC/G++ 编译器 (≥ 7.0)</li>
            <li>C++11 标准库</li>
        </ul>
        
        <h3>1.2 安装编译器</h3>
        <div class="code">
$ sudo apt update
$ sudo apt install g++
        </div>
        
        <h3>1.3 编译程序</h3>
        <h4>方法一：使用编译脚本</h4>
        <div class="code">
$ chmod +x compile.sh
$ ./compile.sh
        </div>
        
        <h4>方法二：手动编译</h4>
        <div class="code">
$ g++ -std=c++11 -o rpn_calc rpn_calc.cpp -lm
        </div>
        
        <div class="success">
            <p><strong>编译成功提示：</strong></p>
            <p>如果编译成功，将生成可执行文件 <code>rpn_calc</code>。</p>
        </div>
        
        <h3>1.4 验证安装</h3>
        <div class="code">
$ ./rpn_calc --help
        </div>
        <p>如果看到帮助信息，说明安装成功。</p>
"""

# 2. 基本使用示例
nbText: """
        <h2>2. 基本使用示例</h2>
        
        <h3>2.1 交互模式</h3>
        <p>启动交互式计算器：</p>
        <div class="code">
$ ./rpn_calc
==========================================
        RPN计算器 - 交互模式
==========================================
输入 'help' 查看帮助, 'q' 退出

> 5 5 +
结果: 10
> 1 2 + 3 + 7 7 * +
结果: 55
> q
再见!
        </div>
        
        <h3>2.2 批量计算模式</h3>
        <p>从文件批量计算表达式：</p>
        <div class="code">
$ ./rpn_calc --batch test_batch.txt
        </div>
        <p>或进入交互模式后使用：</p>
        <div class="code">
> batch test_batch.txt
        </div>
"""

# 3. 所有支持的操作说明
nbText: """
        <h2>3. 所有支持的操作说明</h2>
        
        <h3>3.1 基础数学运算</h3>
        <table>
            <thead>
                <tr>
                    <th>操作符</th>
                    <th>说明</th>
                    <th>示例</th>
                    <th>结果</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><code>+</code></td>
                    <td>加法</td>
                    <td>3 4 +</td>
                    <td>7</td>
                </tr>
                <tr>
                    <td><code>-</code></td>
                    <td>减法</td>
                    <td>10 3 -</td>
                    <td>7</td>
                </tr>
                <tr>
                    <td><code>*</code></td>
                    <td>乘法</td>
                    <td>3 4 *</td>
                    <td>12</td>
                </tr>
                <tr>
                    <td><code>/</code></td>
                    <td>除法</td>
                    <td>15 3 /</td>
                    <td>5</td>
                </tr>
            </tbody>
        </table>
        
        <h3>3.2 高级数学函数</h3>
        <table>
            <thead>
                <tr>
                    <th>操作符</th>
                    <th>说明</th>
                    <th>示例</th>
                    <th>结果</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><code>sqrt</code></td>
                    <td>平方根</td>
                    <td>9 sqrt</td>
                    <td>3</td>
                </tr>
                <tr>
                    <td><code>^</code> 或 <code>pow</code></td>
                    <td>幂运算</td>
                    <td>2 3 ^</td>
                    <td>8</td>
                </tr>
                <tr>
                    <td><code>sin</code></td>
                    <td>正弦函数（弧度）</td>
                    <td>3.14159 sin</td>
                    <td>≈0</td>
                </tr>
                <tr>
                    <td><code>cos</code></td>
                    <td>余弦函数（弧度）</td>
                    <td>0 cos</td>
                    <td>1</td>
                </tr>
                <tr>
                    <td><code>tan</code></td>
                    <td>正切函数（弧度）</td>
                    <td>0.785398 tan</td>
                    <td>≈1</td>
                </tr>
            </tbody>
        </table>
        
        <h3>3.3 特殊功能</h3>
        <table>
            <thead>
                <tr>
                    <th>操作符</th>
                    <th>说明</th>
                    <th>示例</th>
                    <th>结果</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><code>fib</code></td>
                    <td>斐波那契数列第n项</td>
                    <td>5 fib</td>
                    <td>5 (0,1,1,2,3,5)</td>
                </tr>
                <tr>
                    <td><code>pascal</code></td>
                    <td>杨辉三角第n行</td>
                    <td>3 pascal</td>
                    <td>显示 1 3 3 1</td>
                </tr>
            </tbody>
        </table>
        
        <h3>3.4 变量操作</h3>
        <table>
            <thead>
                <tr>
                    <th>操作符</th>
                    <th>说明</th>
                    <th>示例</th>
                    <th>结果</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><code>=var</code></td>
                    <td>变量赋值</td>
                    <td>5 =x</td>
                    <td>x = 5</td>
                </tr>
                <tr>
                    <td><code>$var</code></td>
                    <td>变量取值</td>
                    <td>$x</td>
                    <td>5</td>
                </tr>
                <tr>
                    <td><code>$x $y *</code></td>
                    <td>使用变量计算</td>
                    <td>5 =x 3 =y $x $y *</td>
                    <td>15</td>
                </tr>
            </tbody>
        </table>
        
        <h3>3.5 栈操作命令</h3>
        <table>
            <thead>
                <tr>
                    <th>命令</th>
                    <th>说明</th>
                    <th>示例</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><code>show</code></td>
                    <td>显示栈内容</td>
                    <td>1 2 3 show</td>
                </tr>
                <tr>
                    <td><code>clear</code></td>
                    <td>清空栈</td>
                    <td>clear</td>
                </tr>
                <tr>
                    <td><code>swap</code></td>
                    <td>交换栈顶两个元素</td>
                    <td>1 2 swap</td>
                </tr>
                <tr>
                    <td><code>dup</code></td>
                    <td>复制栈顶元素</td>
                    <td>5 dup</td>
                </tr>
                <tr>
                    <td><code>drop</code></td>
                    <td>丢弃栈顶元素</td>
                    <td>1 2 drop</td>
                </tr>
                <tr>
                    <td><code>history</code></td>
                    <td>显示历史记录</td>
                    <td>history</td>
                </tr>
            </tbody>
        </table>
"""

# 4. 错误代码和异常说明
nbText: """
        <h2>4. 错误代码和异常说明</h2>
        
        <div class="warning">
            <p><strong>注意：</strong>以下错误情况会被检测并给出明确的错误信息。</p>
        </div>
        
        <h3>4.1 常见错误类型</h3>
        <table>
            <thead>
                <tr>
                    <th>错误类型</th>
                    <th>错误信息示例</th>
                    <th>原因</th>
                    <th>解决方法</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>除零错误</td>
                    <td><code>错误: 除零错误: 除数不能为零</code></td>
                    <td>尝试除以0</td>
                    <td>检查除数是否为零</td>
                </tr>
                <tr>
                    <td>栈空错误</td>
                    <td><code>错误: 栈空错误: 操作 '+' 需要 2 个操作数</code></td>
                    <td>操作数不足</td>
                    <td>确保栈中有足够的操作数</td>
                </tr>
                <tr>
                    <td>语法错误</td>
                    <td><code>错误: 语法错误: 未知操作符 'xyz'</code></td>
                    <td>未知操作符</td>
                    <td>检查操作符拼写</td>
                </tr>
                <tr>
                    <td>数学错误</td>
                    <td><code>错误: 数学错误: 不能对负数开平方根</code></td>
                    <td>无效的数学运算</td>
                    <td>确保数学运算参数有效</td>
                </tr>
                <tr>
                    <td>变量错误</td>
                    <td><code>错误: 变量错误: 变量 'x' 未定义</code></td>
                    <td>使用未定义的变量</td>
                    <td>先使用 =x 定义变量</td>
                </tr>
                <tr>
                    <td>参数错误</td>
                    <td><code>错误: 参数错误: fib操作符需要非负整数</code></td>
                    <td>函数参数无效</td>
                    <td>检查参数类型和范围</td>
                </tr>
            </tbody>
        </table>
        
        <h3>4.2 错误处理示例</h3>
        <div class="code">
# 除零错误
> 5 0 /
错误: 除零错误: 除数不能为零

# 栈空错误
> +
错误: 栈空错误: 操作 '+' 需要 2 个操作数

# 负数的平方根
> -1 sqrt
错误: 数学错误: 不能对负数开平方根
        </div>
"""

# 5. 示例输入输出
nbText: """
        <h2>5. 示例输入输出</h2>
        
        <h3>5.1 基本计算</h3>
        <div class="code">
> 1 2 + 3 + 7 7 * +
结果: 55

计算过程：
1 2 +   → 3
3 3 +   → 6
7 7 *   → 49
6 49 +  → 55
        </div>
        
        <h3>5.2 复杂表达式</h3>
        <div class="code">
> 3 4 + 5 * 2 / sqrt
结果: 4.1833

计算过程：
3 4 +   → 7
7 5 *   → 35
35 2 /  → 17.5
17.5 sqrt → 4.1833
        </div>
        
        <h3>5.3 变量使用</h3>
        <div class="code">
> 5 =radius
变量 radius = 5
> $radius $radius * 3.14159 *
结果: 78.5398  (计算 πr²)
        </div>
        
        <h3>5.4 斐波那契数列</h3>
        <div class="code">
> 0 fib
结果: 0
> 1 fib
结果: 1
> 5 fib
结果: 5
> 10 fib
结果: 55
        </div>
"""

# 6. 其他补充信息
nbText: """
        <h2>6. 其他补充信息</h2>
        
        <h3>6.1 命令行参数</h3>
        <table>
            <thead>
                <tr>
                    <th>参数</th>
                    <th>简写</th>
                    <th>说明</th>
                    <th>示例</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><code>--help</code></td>
                    <td><code>-h</code></td>
                    <td>显示帮助信息</td>
                    <td><code>./rpn_calc --help</code></td>
                </tr>
                <tr>
                    <td><code>--batch</code></td>
                    <td><code>-b</code></td>
                    <td>批量计算模式</td>
                    <td><code>./rpn_calc --batch file.txt</code></td>
                </tr>
                <tr>
                    <td>(无参数)</td>
                    <td></td>
                    <td>启动交互模式</td>
                    <td><code>./rpn_calc</code></td>
                </tr>
            </tbody>
        </table>
        
        <h3>6.2 使用建议</h3>
        <ul>
            <li>使用<code>show</code>命令查看当前栈状态</li>
            <li>使用<code>clear</code>命令清空栈重新开始</li>
            <li>使用变量存储重复使用的值</li>
            <li>批量计算时，将表达式保存在文件中</li>
        </ul>
        
        <div class="footer">
            <p>© 2025 RPN Calculator Project | 版本 1.0</p>
            <p>本项目作为C++编程课程作业提交，遵循教育用途许可。</p>
        </div>
    </div>
</body>
</html>
"""

# 保存文档 - 无参数调用
nbSave()

let outputFile = nbConfig.outputPath
echo "RPN计算器使用手册已生成: " & outputFile
echo "请在浏览器中打开查看: " & outputFile
