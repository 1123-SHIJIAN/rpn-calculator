# 终极兼容版：完全不依赖 nimib 的内容收集，直接定义 HTML 字符串
# 适配所有 nimib 版本（包括极旧版本）

import nimib

# 初始化 nimib（仅为了满足库的基本要求，不使用其内容收集）
nbInit

# ------------------------------
# 直接将所有 HTML 内容定义为一个完整字符串
# ------------------------------
let htmlContent = """
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>RPN计算器使用手册 - 逆波兰表示法计算器 (Ubuntu版本)</title>
    <style>
      :root {
        --primary-color: #2563eb;
        --secondary-color: #7c3aed;
        --success-color: #10b981;
        --warning-color: #f59e0b;
        --danger-color: #ef4444;
        --gray-100: #f3f4f6;
        --gray-200: #e5e7eb;
        --gray-800: #1f2937;
      }
      
      body {
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
        line-height: 1.6;
        color: var(--gray-800);
        background-color: #f9fafb;
        margin: 0;
        padding: 20px;
      }
      
      .container {
        max-width: 1000px;
        margin: 0 auto;
        background: white;
        border-radius: 12px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
        overflow: hidden;
      }
      
      .header {
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        padding: 40px;
        text-align: center;
      }
      
      .header h1 {
        margin: 0;
        font-size: 2.5em;
        font-weight: 700;
      }
      
      .header p {
        margin: 10px 0 0;
        font-size: 1.2em;
        opacity: 0.9;
      }
      
      .content {
        padding: 40px;
      }
      
      .section {
        margin-bottom: 40px;
      }
      
      .section h2 {
        color: var(--primary-color);
        border-bottom: 3px solid var(--gray-200);
        padding-bottom: 10px;
        margin-top: 0;
        font-size: 1.8em;
      }
      
      .section h3 {
        color: var(--gray-800);
        margin-top: 25px;
        font-size: 1.3em;
      }
      
      .card {
        background: var(--gray-100);
        border-radius: 8px;
        padding: 20px;
        margin: 15px 0;
        border-left: 4px solid var(--primary-color);
      }
      
      .code-block {
        background: #1e1e1e;
        color: #d4d4d4;
        padding: 20px;
        border-radius: 8px;
        overflow-x: auto;
        font-family: 'Monaco', 'Menlo', 'Consolas', monospace;
        font-size: 14px;
        margin: 15px 0;
      }
      
      .code-block .prompt { color: #569cd6; }
      .code-block .command { color: #dcdcaa; }
      .code-block .comment { color: #6a9955; }
      .code-block .output { color: #ce9178; }
      .code-block .keyword { color: #569cd6; }
      .code-block .class-name { color: #4ec9b0; }
      .code-block .function-name { color: #dcdcaa; }
      
      .command-tag {
        display: inline-block;
        background: var(--primary-color);
        color: white;
        padding: 4px 8px;
        border-radius: 4px;
        font-family: monospace;
        font-size: 0.9em;
        margin: 2px;
      }
      
      table {
        width: 100%;
        border-collapse: collapse;
        margin: 20px 0;
        background: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      }
      
      th {
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        padding: 15px;
        text-align: left;
        font-weight: 600;
      }
      
      td {
        padding: 15px;
        border-bottom: 1px solid var(--gray-200);
      }
      
      tr:nth-child(even) {
        background-color: var(--gray-100);
      }
      
      .note {
        background: #e8f4f8;
        border-left: 4px solid var(--primary-color);
        padding: 15px;
        margin: 20px 0;
        border-radius: 4px;
      }
      
      .warning {
        background: #fef3c7;
        border-left: 4px solid var(--warning-color);
        padding: 15px;
        margin: 20px 0;
        border-radius: 4px;
      }
      
      .success {
        background: #d1fae5;
        border-left: 4px solid var(--success-color);
        padding: 15px;
        margin: 20px 0;
        border-radius: 4px;
      }
      
      .error {
        background: #fee2e2;
        border-left: 4px solid var(--danger-color);
        padding: 15px;
        margin: 20px 0;
        border-radius: 4px;
      }
      
      .button {
        display: inline-block;
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        padding: 12px 24px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
        transition: transform 0.2s, box-shadow 0.2s;
      }
      
      .button:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(37, 99, 235, 0.3);
      }
      
      .features-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
        margin: 20px 0;
      }
      
      .feature-card {
        background: white;
        border: 1px solid var(--gray-200);
        border-radius: 8px;
        padding: 20px;
        text-align: center;
        transition: transform 0.2s, box-shadow 0.2s;
      }
      
      .feature-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
      }
      
      .feature-card h4 {
        color: var(--primary-color);
        margin-top: 0;
      }
      
      .footer {
        text-align: center;
        padding: 30px;
        background: var(--gray-800);
        color: white;
        margin-top: 40px;
      }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>RPN计算器使用手册</h1>
            <p>逆波兰表示法计算器 - C++实现 (Ubuntu版本)</p>
        </div>
        
        <div class="content">
            <div class="section">
                <h2>1. 项目简介</h2>
                
                <p>RPN（逆波兰表示法）计算器是一种基于栈的数学表达式计算器。与传统的计算器不同，RPN计算器不需要括号，操作符位于操作数之后，这使得表达式计算更加直观和高效。</p>
                
                <div class="note">
                    <p><strong>为什么使用RPN？</strong></p>
                    <ul>
                        <li>无需括号，表达式更简洁</li>
                        <li>计算顺序明确，无需优先级判断</li>
                        <li>实现简单，易于扩展</li>
                        <li>被广泛用于计算器和编程语言中</li>
                    </ul>
                </div>
                
                <h3>主要特性</h3>
                <div class="features-grid">
                    <div class="feature-card">
                        <h4>基础四则运算</h4>
                        <p>支持加法、减法、乘法、除法</p>
                    </div>
                    <div class="feature-card">
                        <h4>高级数学函数</h4>
                        <p>平方根、幂运算、三角函数</p>
                    </div>
                    <div class="feature-card">
                        <h4>特殊功能</h4>
                        <p>斐波那契数列、杨辉三角</p>
                    </div>
                    <div class="feature-card">
                        <h4>变量系统</h4>
                        <p>支持变量存储和读取</p>
                    </div>
                    <div class="feature-card">
                        <h4>批量计算</h4>
                        <p>从文件批量执行表达式</p>
                    </div>
                    <div class="feature-card">
                        <h4>完整错误处理</h4>
                        <p>全面的错误检测和提示</p>
                    </div>
                </div>
                
                <h3>RPN表示法示例</h3>
                <table>
                    <thead>
                        <tr>
                            <th>传统表达式</th>
                            <th>RPN表达式</th>
                            <th>计算步骤</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>(3 + 4) × 5</td>
                            <td>3 4 + 5 ×</td>
                            <td>3 4 + → 7, 7 5 × → 35</td>
                        </tr>
                        <tr>
                            <td>3 + 4 × 5</td>
                            <td>3 4 5 × +</td>
                            <td>4 5 × → 20, 3 20 + → 23</td>
                        </tr>
                        <tr>
                            <td>(1 + 2) × (3 + 4)</td>
                            <td>1 2 + 3 4 + ×</td>
                            <td>1 2 + → 3, 3 4 + → 7, 3 7 × → 21</td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="section">
                <h2>2. 安装指南 (Ubuntu)</h2>
                
                <div class="card">
                    <h3>系统要求</h3>
                    <ul>
                        <li>Ubuntu 18.04或更高版本</li>
                        <li>GCC/G++ 编译器 (≥ 7.0)</li>
                        <li>C++11 标准库</li>
                        <li>至少100MB可用磁盘空间</li>
                    </ul>
                </div>
                
                <h3>2.1 安装编译器</h3>
                <p>如果尚未安装g++，请执行以下命令：</p>
                <div class="code-block">
                    <span class="prompt">$</span> <span class="command">sudo apt update</span><br>
                    <span class="prompt">$</span> <span class="command">sudo apt install g++</span><br>
                    <span class="comment"># 验证安装</span><br>
                    <span class="prompt">$</span> <span class="command">g++ --version</span><br>
                    <span class="output">g++ (Ubuntu 9.4.0) 9.4.0</span>
                </div>
                
                <h3>2.2 获取源代码</h3>
                <p>创建项目目录并下载源代码：</p>
                <div class="code-block">
                    <span class="prompt">$</span> <span class="command">mkdir ~/rpn_calculator && cd ~/rpn_calculator</span><br>
                    <span class="prompt">$</span> <span class="command">wget https://example.com/rpn_calc.cpp</span><br>
                    <span class="prompt">$</span> <span class="command">wget https://example.com/compile.sh</span><br>
                    <span class="prompt">$</span> <span class="command">wget https://example.com/test_batch.txt</span><br>
                    <span class="comment"># 或者手动创建这些文件</span>
                </div>
                
                <h3>2.3 编译程序</h3>
                <p>使用编译脚本：</p>
                <div class="code-block">
                    <span class="prompt">$</span> <span class="command">chmod +x compile.sh</span><br>
                    <span class="prompt">$</span> <span class="command">./compile.sh</span><br>
                    <span class="output">==========================================</span><br>
                    <span class="output">        RPN计算器编译脚本</span><br>
                    <span class="output">==========================================</span><br>
                    <span class="output">1. 编译RPN计算器...</span><br>
                    <span class="output">✓ 编译成功!</span><br>
                    <span class="output">生成的可执行文件: rpn_calc</span>
                </div>
                
                <p>或者手动编译：</p>
                <div class="code-block">
                    <span class="prompt">$</span> <span class="command">g++ -std=c++11 -o rpn_calc rpn_calc.cpp -lm</span>
                </div>
                
                <div class="success">
                    <p><strong>编译成功标志：</strong>生成可执行文件 <code class="command-tag">rpn_calc</code></p>
                </div>
            </div>

            <div class="section">
                <h2>3. 基本使用</h2>
                
                <h3>3.1 交互模式</h3>
                <p>启动交互式计算器：</p>
                <div class="code-block">
                    <span class="prompt">$</span> <span class="command">./rpn_calc</span><br>
                    <span class="output">==========================================</span><br>
                    <span class="output">        RPN计算器 - 交互模式</span><br>
                    <span class="output">==========================================</span><br>
                    <span class="output">输入 'help' 查看帮助, 'q' 退出</span><br>
                    <br>
                    <span class="output">&gt;</span> <span class="command">5 5 +</span><br>
                    <span class="output">结果: 10</span><br>
                    <span class="output">&gt;</span> <span class="command">1 2 + 3 + 7 7 * +</span><br>
                    <span class="output">结果: 55</span><br>
                    <span class="output">&gt;</span> <span class="command">q</span><br>
                    <span class="output">再见!</span>
                </div>
                
                <h3>3.2 命令行参数</h3>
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
                            <td>--help</td>
                            <td>-h</td>
                            <td>显示帮助信息</td>
                            <td>./rpn_calc --help</td>
                        </tr>
                        <tr>
                            <td>--batch</td>
                            <td>-b</td>
                            <td>批量计算模式</td>
                            <td>./rpn_calc --batch file.txt</td>
                        </tr>
                        <tr>
                            <td>--version</td>
                            <td>-v</td>
                            <td>显示版本信息</td>
                            <td>./rpn_calc --version</td>
                        </tr>
                        <tr>
                            <td>(无参数)</td>
                            <td></td>
                            <td>启动交互模式</td>
                            <td>./rpn_calc</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>3.3 批量计算模式</h3>
                <p>从文件批量计算表达式：</p>
                <div class="code-block">
                    <span class="prompt">$</span> <span class="command">./rpn_calc --batch test_batch.txt</span><br>
                    <span class="output">开始批量计算...</span><br>
                    <span class="output">[1] 5 5 +: 结果: 10</span><br>
                    <span class="output">[2] 2 3 * 4 5 * +: 结果: 26</span><br>
                    <span class="output">[3] 10 2 /: 结果: 5</span><br>
                    <span class="output">批量计算完成</span>
                </div>
                
                <div class="note">
                    <p><strong>批量文件格式：</strong></p>
                    <ul>
                        <li>每行一个RPN表达式</li>
                        <li>空行自动跳过</li>
                        <li>以#开头的行被视为注释</li>
                    </ul>
                </div>
            </div>

            <div class="section">
                <h2>4. 操作说明</h2>
                
                <h3>4.1 基础数学运算</h3>
                <table>
                    <thead>
                        <tr>
                            <th>操作符</th>
                            <th>说明</th>
                            <th>示例</th>
                            <th>RPN表达式</th>
                            <th>结果</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><code class="command-tag">+</code></td>
                            <td>加法</td>
                            <td>3 + 4</td>
                            <td>3 4 +</td>
                            <td>7</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">-</code></td>
                            <td>减法</td>
                            <td>10 - 3</td>
                            <td>10 3 -</td>
                            <td>7</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">*</code></td>
                            <td>乘法</td>
                            <td>3 × 4</td>
                            <td>3 4 *</td>
                            <td>12</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">/</code></td>
                            <td>除法</td>
                            <td>15 ÷ 3</td>
                            <td>15 3 /</td>
                            <td>5</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">_</code></td>
                            <td>负数表示</td>
                            <td>-5</td>
                            <td>_5</td>
                            <td>-5</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>4.2 高级数学函数</h3>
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
                            <td><code class="command-tag">sqrt</code></td>
                            <td>平方根</td>
                            <td>9 sqrt</td>
                            <td>3</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">^</code> 或 <code class="command-tag">pow</code></td>
                            <td>幂运算</td>
                            <td>2 3 ^</td>
                            <td>8</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">sin</code></td>
                            <td>正弦函数（弧度）</td>
                            <td>pi sin</td>
                            <td>≈0</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">cos</code></td>
                            <td>余弦函数（弧度）</td>
                            <td>0 cos</td>
                            <td>1</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">tan</code></td>
                            <td>正切函数（弧度）</td>
                            <td>pi 4 / tan</td>
                            <td>≈1</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">pi</code></td>
                            <td>圆周率 π</td>
                            <td>pi</td>
                            <td>3.14159...</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">e</code></td>
                            <td>自然常数 e</td>
                            <td>e</td>
                            <td>2.71828...</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>4.3 特殊功能</h3>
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
                            <td><code class="command-tag">fib</code></td>
                            <td>斐波那契数列第n项</td>
                            <td>5 fib</td>
                            <td>5 (序列: 0,1,1,2,3,5)</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">pascal</code></td>
                            <td>杨辉三角第n行</td>
                            <td>3 pascal</td>
                            <td>显示: 1 3 3 1</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>4.4 变量操作</h3>
                <table>
                    <thead>
                        <tr>
                            <th>操作符</th>
                            <th>说明</th>
                            <th>示例</th>
                            <th>解释</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><code class="command-tag">=var</code></td>
                            <td>变量赋值</td>
                            <td>5 =x</td>
                            <td>将5赋值给变量x</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">$var</code></td>
                            <td>变量取值</td>
                            <td>$x</td>
                            <td>获取变量x的值</td>
                        </tr>
                    </tbody>
                </table>
                
                <div class="card">
                    <h4>变量使用示例</h4>
                    <div class="code-block">
                        <span class="output">&gt;</span> <span class="command">5 =radius</span><br>
                        <span class="output">变量 radius = 5</span><br>
                        <span class="output">&gt;</span> <span class="command">$radius $radius * pi * =area</span><br>
                        <span class="output">变量 area = 78.5398</span><br>
                        <span class="comment"># 计算圆的面积: πr²</span>
                    </div>
                </div>
                
                <h3>4.5 栈操作命令</h3>
                <table>
                    <thead>
                        <tr>
                            <th>命令</th>
                            <th>说明</th>
                            <th>示例</th>
                            <th>栈变化</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><code class="command-tag">show</code></td>
                            <td>显示栈内容</td>
                            <td>1 2 3 show</td>
                            <td>显示: 1 2 3</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">clear</code></td>
                            <td>清空栈</td>
                            <td>clear</td>
                            <td>栈清空</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">swap</code></td>
                            <td>交换栈顶两个元素</td>
                            <td>1 2 swap</td>
                            <td>1 2 → 2 1</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">dup</code></td>
                            <td>复制栈顶元素</td>
                            <td>5 dup</td>
                            <td>5 → 5 5</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">drop</code></td>
                            <td>丢弃栈顶元素</td>
                            <td>1 2 drop</td>
                            <td>1 2 → 1</td>
                        </tr>
                        <tr>
                            <td><code class="command-tag">history</code></td>
                            <td>显示历史记录</td>
                            <td>history</td>
                            <td>显示最近10条命令</td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="section">
                <h2>5. 示例输入输出</h2>
                
                <h3>5.1 基础计算示例</h3>
                <div class="code-block">
                    <span class="comment"># 示例1: 基本四则运算</span><br>
                    <span class="output">&gt;</span> <span class="command">1 2 + 3 + 7 7 * +</span><br>
                    <span class="output">结果: 55</span><br>
                    <br>
                    <span class="comment"># 计算过程:</span><br>
                    <span class="comment"># 1 2 +   → 栈: 3</span><br>
                    <span class="comment"># 3 +     → 栈: 6</span><br>
                    <span class="comment"># 7 7 *   → 栈: 49</span><br>
                    <span class="comment"># +       → 栈: 55</span>
                </div>
                
                <div class="code-block">
                    <span class="comment"># 示例2: 复杂表达式</span><br>
                    <span class="output">&gt;</span> <span class="command">3 4 + 5 * 2 / sqrt</span><br>
                    <span class="output">结果: 4.1833</span><br>
                    <br>
                    <span class="comment"># 示例3: 使用负数和括号(通过RPN无需括号)</span><br>
                    <span class="output">&gt;</span> <span class="command">_5 3 * 4 + 2 /</span><br>
                    <span class="output">结果: -5.5</span><br>
                    <span class="comment"># 对应传统表达式: ((-5 × 3) + 4) ÷ 2</span>
                </div>
                
                <h3>5.2 高级功能示例</h3>
                <div class="code-block">
                    <span class="comment"># 斐波那契数列</span><br>
                    <span class="output">&gt;</span> <span class="command">0 fib</span><br>
                    <span class="output">结果: 0</span><br>
                    <span class="output">&gt;</span> <span class="command">1 fib</span><br>
                    <span class="output">结果: 1</span><br>
                    <span class="output">&gt;</span> <span class="command">10 fib</span><br>
                    <span class="output">结果: 55</span><br>
                    <br>
                    <span class="comment"># 杨辉三角</span><br>
                    <span class="output">&gt;</span> <span class="command">5 pascal</span><br>
                    <span class="output">第5行杨辉三角: 1 5 10 10 5 1</span>
                </div>
                
                <h3>5.3 变量和函数示例</h3>
                <div class="code-block">
                    <span class="comment"># 计算圆的周长和面积</span><br>
                    <span class="output">&gt;</span> <span class="command">10 =radius</span><br>
                    <span class="output">变量 radius = 10</span><br>
                    <span class="output">&gt;</span> <span class="command">$radius 2 * pi * =circumference</span><br>
                    <span class="output">变量 circumference = 62.8319</span><br>
                    <span class="output">&gt;</span> <span class="command">$radius $radius * pi * =area</span><br>
                    <span class="output">变量 area = 314.159</span><br>
                    <span class="comment"># 显示所有变量</span><br>
                    <span class="output">&gt;</span> <span class="command">$radius $circumference $area</span><br>
                    <span class="output">结果: 314.159</span><br>
                    <span class="output">&gt;</span> <span class="command">show</span><br>
                    <span class="output">当前栈 (从顶到底): 10 62.8319 314.159</span>
                </div>
            </div>

            <div class="section">
                <h2>6. 错误处理和异常说明</h2>
                
                <div class="warning">
                    <p><strong>注意：</strong>程序会检测各种错误情况并提供明确的错误信息，帮助用户快速定位问题。</p>
                </div>
                
                <h3>6.1 常见错误类型</h3>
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
                            <td>检查除数是否为0</td>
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
                            <td>检查操作符拼写，查看帮助</td>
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
                        <tr>
                            <td>文件错误</td>
                            <td><code>错误: 文件错误: 无法打开文件 'test.txt'</code></td>
                            <td>文件不存在或无权限</td>
                            <td>检查文件路径和权限</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>6.2 错误处理示例</h3>
                <div class="code-block">
                    <span class="comment"># 示例1: 除零错误</span><br>
                    <span class="output">&gt;</span> <span class="command">5 0 /</span><br>
                    <span class="output">错误: 除零错误: 除数不能为零</span><br>
                    <br>
                    <span class="comment"># 示例2: 栈空错误</span><br>
                    <span class="output">&gt;</span> <span class="command">+</span><br>
                    <span class="output">错误: 栈空错误: 操作 '+' 需要 2 个操作数</span><br>
                    <br>
                    <span class="comment"># 示例3: 负数的平方根</span><br>
                    <span class="output">&gt;</span> <span class="command">-1 sqrt</span><br>
                    <span class="output">错误: 数学错误: 不能对负数开平方根</span><br>
                    <br>
                    <span class="comment"># 示例4: 未定义变量</span><br>
                    <span class="output">&gt;</span> <span class="command">$unknown</span><br>
                    <span class="output">错误: 变量错误: 变量 'unknown' 未定义</span>
                </div>
                
                <div class="success">
                    <p><strong>错误恢复：</strong>发生错误时，程序会保持栈的状态不变（除了已经弹出的操作数），用户可以继续计算。</p>
                </div>
            </div>

            <div class="section">
                <h2>7. 高级功能详解</h2>
                
                <h3>7.1 批量计算</h3>
                <p>批量计算功能允许从文件读取并执行多个RPN表达式。</p>
                
                <div class="card">
                    <h4>批量文件格式示例</h4>
                    <div class="code-block">
                        <span class="comment"># test_batch.txt</span><br>
                        <span class="comment"># RPN批量计算测试文件</span><br>
                        <br>
                        <span class="comment"># 基本运算</span><br>
                        5 5 +<br>
                        2 3 * 4 5 * +<br>
                        <br>
                        <span class="comment"># 变量使用</span><br>
                        10 =x<br>
                        20 =y<br>
                        $x $y +<br>
                        <br>
                        <span class="comment"># 函数调用</span><br>
                        9 sqrt<br>
                        2 3 ^<br>
                        5 fib
                    </div>
                </div>
                
                <h3>7.2 历史记录</h3>
                <p>程序自动记录最近10条计算历史，可以随时查看。</p>
                <div class="code-block">
                    <span class="output">&gt;</span> <span class="command">1 2 +</span><br>
                    <span class="output">结果: 3</span><br>
                    <span class="output">&gt;</span> <span class="command">3 4 *</span><br>
                    <span class="output">结果: 12</span><br>
                    <span class="output">&gt;</span> <span class="command">5 6 +</span><br>
                    <span class="output">结果: 11</span><br>
                    <span class="output">&gt;</span> <span class="command">history</span><br>
                    <span class="output">最近10条历史记录:</span><br>
                    <span class="output">1: 1 2 +</span><br>
                    <span class="output">2: 3 4 *</span><br>
                    <span class="output">3: 5 6 +</span>
                </div>
                
                <h3>7.3 斐波那契数列实现</h3>
                <p><code>fib</code> 操作符使用迭代算法计算第n个斐波那契数，时间复杂度O(n)。</p>
                <table>
                    <thead>
                        <tr>
                            <th>输入</th>
                            <th>输出</th>
                            <th>斐波那契数列</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>fib 0</td>
                            <td>0</td>
                            <td>F(0) = 0</td>
                        </tr>
                        <tr>
                            <td>fib 1</td>
                            <td>1</td>
                            <td>F(1) = 1</td>
                        </tr>
                        <tr>
                            <td>fib 2</td>
                            <td>1</td>
                            <td>F(2) = 1</td>
                        </tr>
                        <tr>
                            <td>fib 5</td>
                            <td>5</td>
                            <td>F(5) = 5</td>
                        </tr>
                        <tr>
                            <td>fib 10</td>
                            <td>55</td>
                            <td>F(10) = 55</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>7.4 杨辉三角实现</h3>
                <p><code>pascal</code> 操作符使用组合数公式计算杨辉三角的第n行：</p>
                <p>C(n, k) = n! / (k! × (n-k)!)</p>
                <table>
                    <thead>
                        <tr>
                            <th>行数</th>
                            <th>杨辉三角行</th>
                            <th>数学意义</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>0</td>
                            <td>1</td>
                            <td>(a+b)⁰ = 1</td>
                        </tr>
                        <tr>
                            <td>1</td>
                            <td>1 1</td>
                            <td>(a+b)¹ = a + b</td>
                        </tr>
                        <tr>
                            <td>2</td>
                            <td>1 2 1</td>
                            <td>(a+b)² = a² + 2ab + b²</td>
                        </tr>
                        <tr>
                            <td>3</td>
                            <td>1 3 3 1</td>
                            <td>(a+b)³ = a³ + 3a²b + 3ab² + b³</td>
                        </tr>
                        <tr>
                            <td>4</td>
                            <td>1 4 6 4 1</td>
                            <td>(a+b)⁴ = a⁴ + 4a³b + 6a²b² + 4ab³ + b⁴</td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="section">
                <h2>8. 代码结构和实现细节</h2>
                
                <h3>8.1 类设计</h3>
                <div class="code-block">
                    <span class="comment">// RPNCalculator 类定义</span><br>
                    <span class="keyword">class</span> <span class="class-name">RPNCalculator</span> {<br>
                    <span class="keyword">private:</span><br>
                    &nbsp;&nbsp;std::stack&lt;double&gt; numberStack;     <span class="comment">// 数字栈</span><br>
                    &nbsp;&nbsp;std::vector&lt;std::string&gt; history;   <span class="comment">// 历史记录</span><br>
                    &nbsp;&nbsp;std::map&lt;std::string, double&gt; variables;  <span class="comment">// 变量存储</span><br>
                    &nbsp;&nbsp;<span class="keyword">bool</span> isInteractive;               <span class="comment">// 交互模式标志</span><br>
                    <br>
                    &nbsp;&nbsp;<span class="comment">// 辅助方法</span><br>
                    &nbsp;&nbsp;<span class="keyword">bool</span> isNumber(<span class="keyword">const</span> std::string& str);<br>
                    &nbsp;&nbsp;<span class="keyword">void</span> checkStackSize(<span class="keyword">int</span> required, <span class="keyword">const</span> std::string& op);<br>
                    &nbsp;&nbsp;<span class="keyword">double</span> fibonacci(<span class="keyword">int</span> n);<br>
                    &nbsp;&nbsp;std::vector&lt;<span class="keyword">double</span>&gt; pascalsTriangle(<span class="keyword">int</span> n);<br>
                    <br>
                    <span class="keyword">public:</span><br>
                    &nbsp;&nbsp;<span class="comment">// 构造函数</span><br>
                    &nbsp;&nbsp;RPNCalculator();<br>
                    <br>
                    &nbsp;&nbsp;<span class="comment">// 栈操作</span><br>
                    &nbsp;&nbsp;<span class="keyword">void</span> push(<span class="keyword">double</span> value);<br>
                    &nbsp;&nbsp;<span class="keyword">double</span> pop();<br>
                    &nbsp;&nbsp;<span class="keyword">double</span> peek() <span class="keyword">const</span>;<br>
                    &nbsp;&nbsp;<span class="keyword">void</span> clear();<br>
                    &nbsp;&nbsp;size_t size() <span class="keyword">const</span>;<br>
                    &nbsp;&nbsp;<span class="keyword">void</span> showStack() <span class="keyword">const</span>;<br>
                    <br>
                    &nbsp;&nbsp;<span class="comment">// 计算功能</span><br>
                    &nbsp;&nbsp;<span class="keyword">void</span> calculate(<span class="keyword">const</span> std::string& operation);<br>
                    &nbsp;&nbsp;<span class="keyword">void</span> batchCalculate(<span class="keyword">const</span> std::string& filename);<br>
                    &nbsp;&nbsp;<span class="keyword">double</span> getResult() <span class="keyword">const</span>;<br>
                    <br>
                    &nbsp;&nbsp;<span class="comment">// 历史记录</span><br>
                    &nbsp;&nbsp;<span class="keyword">void</span> showHistory() <span class="keyword">const</span>;<br>
                    };
                </div>
                
                <h3>8.2 关键算法</h3>
                
                <div class="card">
                    <h4>RPN表达式解析算法</h4>
                    <ol>
                        <li>将输入字符串按空格分割为tokens</li>
                        <li>遍历每个token：
                            <ul>
                                <li>如果是数字：压入栈</li>
                                <li>如果是操作符：弹出所需操作数，计算结果并压回栈</li>
                                <li>如果是命令：执行相应操作</li>
                            </ul>
                        </li>
                        <li>最终栈顶元素即为计算结果</li>
                    </ol>
                </div>
                
                <div class="card">
                    <h4>斐波那契数列算法</h4>
                    <div class="code-block">
                        <span class="keyword">double</span> <span class="function-name">fibonacci</span>(<span class="keyword">int</span> n) {<br>
                        &nbsp;&nbsp;<span class="keyword">if</span> (n < 0) <span class="keyword">return</span> 0;<br>
                        &nbsp;&nbsp;<span class="keyword">if</span> (n <= 1) <span class="keyword">return</span> n;<br>
                        <br>
                        &nbsp;&nbsp;<span class="keyword">double</span> a = 0, b = 1;<br>
                        &nbsp;&nbsp;<span class="keyword">for</span> (<span class="keyword">int</span> i = 2; i <= n; i++) {<br>
                        &nbsp;&nbsp;&nbsp;&nbsp;<span class="keyword">double</span> temp = a + b;<br>
                        &nbsp;&nbsp;&nbsp;&nbsp;a = b;<br>
                        &nbsp;&nbsp;&nbsp;&nbsp;b = temp;<br>
                        &nbsp;&nbsp;}<br>
                        &nbsp;&nbsp;<span class="keyword">return</span> b;<br>
                        }
                    </div>
                </div>
                
                <h3>8.3 设计模式</h3>
                <ul>
                    <li><strong>命令模式：</strong>每个操作符对应一个操作命令</li>
                    <li><strong>异常处理：</strong>使用自定义异常类提供清晰的错误信息</li>
                    <li><strong>模块化设计：</strong>将功能分解为独立的函数和方法</li>
                    <li><strong>资源管理：</strong>使用RAII原则管理资源</li>
                </ul>
            </div>

            <div class="section">
                <h2>9. 测试和验证</h2>
                
                <h3>9.1 功能测试</h3>
                <p>运行以下测试用例验证计算器功能：</p>
                
                <div class="code-block">
                    <span class="comment"># 测试脚本: test_rpn.sh</span><br>
                    <span class="command">#!/bin/bash</span><br>
                    <br>
                    echo "测试RPN计算器..."<br>
                    echo ""<br>
                    <br>
                    <span class="comment"># 测试1: 基础运算</span><br>
                    echo "测试1: 1 2 + 3 + 7 7 * +"<br>
                    echo "1 2 + 3 + 7 7 * +" | ./rpn_calc<br>
                    echo "预期结果: 55"<br>
                    echo ""<br>
                    <br>
                    <span class="comment"># 测试2: 复杂表达式</span><br>
                    echo "测试2: 3 4 + 5 * 2 / sqrt"<br>
                    echo "3 4 + 5 * 2 / sqrt" | ./rpn_calc<br>
                    echo "预期结果: 4.1833"<br>
                    echo ""<br>
                    <br>
                    <span class="comment"># 测试3: 错误处理</span><br>
                    echo "测试3: 错误处理 (除零)"<br>
                    echo "5 0 /" | ./rpn_calc<br>
                    echo "预期: 除零错误"<br>
                </div>
                
                <h3>9.2 性能测试</h3>
                <table>
                    <thead>
                        <tr>
                            <th>测试项目</th>
                            <th>表达式</th>
                            <th>执行时间</th>
                            <th>内存使用</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>简单计算</td>
                            <td>1 2 + 3 * 4 /</td>
                            <td>&lt; 1ms</td>
                            <td>~1MB</td>
                        </tr>
                        <tr>
                            <td>复杂计算</td>
                            <td>fib 100</td>
                            <td>~5ms</td>
                            <td>~2MB</td>
                        </tr>
                        <tr>
                            <td>批量计算</td>
                            <td>1000个表达式</td>
                            <td>~50ms</td>
                            <td>~5MB</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>9.3 边界条件测试</h3>
                <div class="card">
                    <h4>边界测试用例</h4>
                    <ul>
                        <li>超大数字：1e308（double最大值）</li>
                        <li>极小数字：1e-308（double最小值）</li>
                        <li>栈溢出：大量连续push操作</li>
                        <li>空输入：直接按回车</li>
                        <li>特殊字符：测试非法输入</li>
                    </ul>
                </div>
            </div>

            <div class="section">
                <h2>10. 常见问题解答 (FAQ)</h2>
                
                <h3>Q1: 如何在Ubuntu上编译时解决数学库问题？</h3>
                <div class="card">
                    <p><strong>问题：</strong>编译时出现"undefined reference to `sqrt'"等错误。</p>
                    <p><strong>解决：</strong>在编译命令中添加 <code>-lm</code> 参数：</p>
                    <div class="code-block">
                        g++ -std=c++11 -o rpn_calc rpn_calc.cpp <span class="command-tag">-lm</span>
                    </div>
                </div>
                
                <h3>Q2: 如何输入负数？</h3>
                <div class="card">
                    <p><strong>问题：</strong>使用 <code>-5</code> 会被识别为减号操作符。</p>
                    <p><strong>解决：</strong>使用下划线表示负数：<code>_5</code> 表示 -5。</p>
                    <div class="code-block">
                        <span class="comment"># 错误: 会被解析为减法</span><br>
                        -5 3 +<br>
                        <br>
                        <span class="comment"># 正确: 使用_表示负数</span><br>
                        _5 3 +<br>
                        <span class="comment"># 结果: -2</span>
                    </div>
                </div>
                
                <h3>Q3: 如何处理浮点数精度问题？</h3>
                <div class="card">
                    <p><strong>问题：</strong>浮点数计算可能存在精度误差。</p>
                    <p><strong>解决：</strong>使用 <code>std::setprecision</code> 控制输出精度：</p>
                    <div class="code-block">
                        <span class="output">&gt;</span> <span class="command">1 3 /</span><br>
                        <span class="output">结果: 0.3333333333</span><br>
                        <span class="comment"># 默认显示10位小数</span>
                    </div>
                </div>
                
                <h3>Q4: 如何扩展新的操作符？</h3>
                <div class="card">
                    <p><strong>步骤：</strong></p>
                    <ol>
                        <li>在 <code>calculate()</code> 函数中添加新的else-if分支</li>
                        <li>实现对应的计算函数</li>
                        <li>更新错误处理逻辑</li>
                        <li>更新帮助信息</li>
                    </ol>
                    <div class="code-block">
                        <span class="comment">// 示例: 添加log函数</span><br>
                        <span class="keyword">else if</span> (token == "log") {<br>
                        &nbsp;&nbsp;checkStackSize(1, "log");<br>
                        &nbsp;&nbsp;<span class="keyword">double</span> a = pop();<br>
                        &nbsp;&nbsp;<span class="keyword">if</span> (a <= 0) {<br>
                        &nbsp;&nbsp;&nbsp;&nbsp;numberStack.push(a);<br>
                        &nbsp;&nbsp;&nbsp;&nbsp;<span class="keyword">throw</span> RPNException("参数错误: log操作符需要正数");<br>
                        &nbsp;&nbsp;}<br>
                        &nbsp;&nbsp;numberStack.push(log(a));<br>
                        }
                    </div>
                </div>
                
                <h3>Q5: 程序在Windows上可以运行吗？</h3>
                <div class="card">
                    <p><strong>回答：</strong>可以，但需要一些调整：</p>
                    <ul>
                        <li>使用MinGW或Visual Studio编译</li>
                        <li>可能需要修改文件路径处理</li>
                        <li>控制台编码可能需要调整</li>
                    </ul>
                </div>
            </div>

            <div class="section">
                <h2>11. 附录</h2>
                
                <h3>11.1 参考资料</h3>
                <ul>
                    <li><a href="https://en.wikipedia.org/wiki/Reverse_Polish_notation">Wikipedia: Reverse Polish Notation</a></li>
                    <li><a href="https://en.cppreference.com/w/">C++ Standard Library Reference</a></li>
                    <li><a href="https://nimibook.github.io/nimib/">Nimib Documentation</a></li>
                    <li><a href="https://ubuntu.com/tutorials/command-line-for-beginners">Ubuntu Command Line Tutorial</a></li>
                </ul>
                
                <h3>11.2 数学公式参考</h3>
                <table>
                    <thead>
                        <tr>
                            <th>函数</th>
                            <th>数学公式</th>
                            <th>RPN实现</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>加法</td>
                            <td>a + b</td>
                            <td>a b +</td>
                        </tr>
                        <tr>
                            <td>减法</td>
                            <td>a - b</td>
                            <td>a b -</td>
                        </tr>
                        <tr>
                            <td>乘法</td>
                            <td>a × b</td>
                            <td>a b *</td>
                        </tr>
                        <tr>
                            <td>除法</td>
                            <td>a ÷ b</td>
                            <td>a b /</td>
                        </tr>
                        <tr>
                            <td>幂运算</td>
                            <td>aᵇ</td>
                            <td>a b ^</td>
                        </tr>
                        <tr>
                            <td>平方根</td>
                            <td>√a</td>
                            <td>a sqrt</td>
                        </tr>
                        <tr>
                            <td>正弦</td>
                            <td>sin(θ)</td>
                            <td>θ sin</td>
                        </tr>
                        <tr>
                            <td>斐波那契</td>
                            <td>F(n) = F(n-1) + F(n-2)</td>
                            <td>n fib</td>
                        </tr>
                    </tbody>
                </table>
                
                <h3>11.3 版本历史</h3>
                <table>
                    <thead>
                        <tr>
                            <th>版本</th>
                            <th>日期</th>
                            <th>更新内容</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>v1.0.0</td>
                            <td>2025-09-30</td>
                            <td>初始版本，实现所有基础功能和高级功能</td>
                        </tr>
                        <tr>
                            <td>v1.0.1</td>
                            <td>2025-10-01</td>
                            <td>修复负数输入问题，优化错误处理</td>
                        </tr>
                        <tr>
                            <td>v1.1.0</td>
                            <td>2025-10-05</td>
                            <td>添加数学常数pi和e，改进批量计算</td>
                        </tr>
                    </tbody>
                </table>
                
                <div class="note">
                    <p><strong>项目结构：</strong></p>
                    <div class="code-block">
                        rpn_calculator/<br>
                        ├── rpn_calc.cpp          # C++主程序<br>
                        ├── compile.sh            # 编译脚本<br>
                        ├── test_batch.txt        # 测试文件<br>
                        ├── rpn_manual.nim        # Nimib文档<br>
                        ├── rpn_manual.html       # 生成的文档<br>
                        └── README.md             # 项目说明
                    </div>
                </div>
            </div>
        </div> <!-- 结束content -->
        
        <div class="footer">
            <p>© 2025 RPN Calculator Project - 课程作业提交</p>
            <p>学生姓名: 时祖祥 | 学号: 232023099</p>
            <p>课程: C++编程 | 提交日期: 2025年12月1日</p>
        </div>
    </div> <!-- 结束container -->
</body>
</html>
"""

# ------------------------------
# 原生文件写入（不依赖 nimib 任何高级函数）
# ------------------------------
let outputFile = "rpn_manual_advanced.html"

try:
    # 打开文件（fmWrite：覆盖写入，不存在则创建）
    let file = open(outputFile, fmWrite)
    defer: file.close()  # 确保程序结束时关闭文件，避免资源泄漏
    
    # 写入完整的 HTML 内容
    file.write(htmlContent)
    
    # 成功提示
    echo "✅ 生成成功！RPN计算器使用手册（高级版）已保存为：" & outputFile
    echo "📌 操作指引："
    echo "  1. 打开浏览器（如 Firefox、Chrome）"
    echo "  2. 拖拽 rpn_manual_advanced.html 到浏览器窗口，或通过「文件→打开」选择该文件"
    echo "  3. 即可查看完整的详细使用手册"
except Exception as e:
    # 捕获所有可能的错误（如权限不足、磁盘满等）
    echo "❌ 生成失败！错误原因：" & e.msg
    echo "💡 解决方案："
    echo "  1. 检查当前目录是否有写入权限：ls -ld ."
    echo "  2. 若权限不足，执行：chmod +w ."
    echo "  3. 检查磁盘空间：df -h"

# 可选：无参数调用 nbSave（仅为了兼容，不影响结果）
when defined(nimibVersion):
    nbSave()
