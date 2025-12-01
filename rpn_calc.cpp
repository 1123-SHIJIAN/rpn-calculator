#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <stack>
#include <cmath>
#include <algorithm>
#include <iomanip>
#include <limits>
#include <stdexcept>
#include <map>
#include <fstream>
#include <chrono>
#include <cctype>

// 自定义异常类
class RPNException : public std::exception {
private:
    std::string message;
public:
    explicit RPNException(const std::string& msg) : message(msg) {}
    const char* what() const noexcept override {
        return message.c_str();
    }
};

// RPN计算器类
class RPNCalculator {
private:
    std::stack<double> numberStack;
    std::vector<std::string> history;
    std::map<std::string, double> variables;
    bool isInteractive;
    
    // 辅助函数：检查字符串是否为数字
    bool isNumber(const std::string& str) {
        // 检查空字符串
        if (str.empty()) return false;
        
        std::istringstream iss(str);
        double d;
        char c;
        
        // 尝试解析为double
        if (!(iss >> d)) {
            return false;
        }
        
        // 检查是否还有剩余字符（防止 "123abc" 被识别为数字）
        return !(iss >> c);
    }
    
    // 检查栈是否有足够元素
    void checkStackSize(int required, const std::string& op) {
        if (numberStack.size() < static_cast<size_t>(required)) {
            throw RPNException("栈空错误: 操作 '" + op + "' 需要 " + std::to_string(required) + " 个操作数");
        }
    }
    
    // 斐波那契数列计算
    double fibonacci(int n) {
        if (n < 0) return 0;
        if (n <= 1) return n;
        
        double a = 0, b = 1;
        for (int i = 2; i <= n; i++) {
            double temp = a + b;
            a = b;
            b = temp;
        }
        return b;
    }
    
    // 杨辉三角计算
    std::vector<double> pascalsTriangle(int n) {
        std::vector<double> result;
        if (n < 0) return result;
        
        for (int i = 0; i <= n; i++) {
            double val = 1;
            for (int j = 1; j <= i; j++) {
                val = val * (n - i + j) / j;
            }
            result.push_back(val);
        }
        return result;
    }
    
    // 处理负数输入（以'_'开头表示负数）
    std::string handleNegativeNumbers(const std::string& token) {
        if (token.size() > 1 && token[0] == '_') {
            return "-" + token.substr(1);
        }
        return token;
    }

public:
    RPNCalculator() : isInteractive(true) {}
    
    // 压入数字
    void push(double value) {
        numberStack.push(value);
    }
    
    // 弹出数字
    double pop() {
        if (numberStack.empty()) {
            throw RPNException("栈空错误: 尝试从空栈弹出");
        }
        double value = numberStack.top();
        numberStack.pop();
        return value;
    }
    
    // 查看栈顶元素
    double peek() const {
        if (numberStack.empty()) {
            throw RPNException("栈空错误: 栈为空");
        }
        return numberStack.top();
    }
    
    // 清空栈
    void clear() {
        while (!numberStack.empty()) {
            numberStack.pop();
        }
    }
    
    // 获取栈大小
    size_t size() const {
        return numberStack.size();
    }
    
    // 显示栈内容
    void showStack() const {
        if (numberStack.empty()) {
            std::cout << "栈为空" << std::endl;
            return;
        }
        
        std::cout << "当前栈 (从顶到底): ";
        std::stack<double> temp = numberStack;
        std::vector<double> values;
        
        while (!temp.empty()) {
            values.push_back(temp.top());
            temp.pop();
        }
        
        for (auto it = values.rbegin(); it != values.rend(); ++it) {
            std::cout << *it << " ";
        }
        std::cout << std::endl;
    }
    
    // 执行计算
    void calculate(const std::string& operation) {
        std::istringstream iss(operation);
        std::string token;
        std::vector<std::string> tokens;
        
        // 记录历史
        history.push_back(operation);
        if (history.size() > 10) { // 只保留最近10条历史
            history.erase(history.begin());
        }
        
        while (iss >> token) {
            tokens.push_back(token);
        }
        
        for (const auto& t : tokens) {
            std::string processedToken = handleNegativeNumbers(t);
            
            if (isNumber(processedToken)) {
                // 处理数字
                double num;
                std::istringstream(processedToken) >> num;
                numberStack.push(num);
            } else if (processedToken == "+") {
                // 加法
                checkStackSize(2, "+");
                double b = pop();
                double a = pop();
                numberStack.push(a + b);
            } else if (processedToken == "-") {
                // 减法
                checkStackSize(2, "-");
                double b = pop();
                double a = pop();
                numberStack.push(a - b);
            } else if (processedToken == "*") {
                // 乘法
                checkStackSize(2, "*");
                double b = pop();
                double a = pop();
                numberStack.push(a * b);
            } else if (processedToken == "/") {
                // 除法
                checkStackSize(2, "/");
                double b = pop();
                if (b == 0.0) {
                    numberStack.push(b); // 恢复b
                    numberStack.push(pop()); // 恢复a
                    throw RPNException("除零错误: 除数不能为零");
                }
                double a = pop();
                numberStack.push(a / b);
            } else if (processedToken == "sqrt") {
                // 平方根
                checkStackSize(1, "sqrt");
                double a = pop();
                if (a < 0) {
                    numberStack.push(a);
                    throw RPNException("数学错误: 不能对负数开平方根");
                }
                numberStack.push(sqrt(a));
            } else if (processedToken == "^" || processedToken == "pow") {
                // 幂运算
                checkStackSize(2, "^");
                double b = pop();
                double a = pop();
                numberStack.push(pow(a, b));
            } else if (processedToken == "sin") {
                // 正弦
                checkStackSize(1, "sin");
                double a = pop();
                numberStack.push(sin(a));
            } else if (processedToken == "cos") {
                // 余弦
                checkStackSize(1, "cos");
                double a = pop();
                numberStack.push(cos(a));
            } else if (processedToken == "tan") {
                // 正切
                checkStackSize(1, "tan");
                double a = pop();
                numberStack.push(tan(a));
            } else if (processedToken == "fib") {
                // 斐波那契数列
                checkStackSize(1, "fib");
                double n = pop();
                if (n < 0 || n != floor(n)) {
                    numberStack.push(n);
                    throw RPNException("参数错误: fib操作符需要非负整数");
                }
                numberStack.push(fibonacci(static_cast<int>(n)));
            } else if (processedToken == "pascal") {
                // 杨辉三角
                checkStackSize(1, "pascal");
                double n = pop();
                if (n < 0 || n != floor(n) || n > 20) {
                    numberStack.push(n);
                    throw RPNException("参数错误: pascal操作符需要0-20的整数");
                }
                auto triangle = pascalsTriangle(static_cast<int>(n));
                std::cout << "第" << n << "行杨辉三角: ";
                for (size_t i = 0; i < triangle.size(); i++) {
                    std::cout << triangle[i];
                    if (i < triangle.size() - 1) std::cout << " ";
                }
                std::cout << std::endl;
            } else if (processedToken == "swap") {
                // 交换栈顶两个元素
                checkStackSize(2, "swap");
                double b = pop();
                double a = pop();
                numberStack.push(b);
                numberStack.push(a);
            } else if (processedToken == "dup") {
                // 复制栈顶元素
                checkStackSize(1, "dup");
                double a = peek();
                numberStack.push(a);
            } else if (processedToken == "drop") {
                // 丢弃栈顶元素
                checkStackSize(1, "drop");
                pop();
            } else if (processedToken == "clear") {
                // 清空栈
                clear();
            } else if (processedToken == "show") {
                // 显示栈
                showStack();
            } else if (processedToken == "history") {
                // 显示历史
                showHistory();
            } else if (processedToken.size() > 1 && processedToken[0] == '=') {
                // 变量赋值
                std::string varName = processedToken.substr(1);
                checkStackSize(1, "=" + varName);
                double value = pop();
                variables[varName] = value;
                std::cout << "变量 " << varName << " = " << value << std::endl;
            } else if (processedToken.size() > 0 && processedToken[0] == '$') {
                // 变量使用
                std::string varName = processedToken.substr(1);
                if (variables.find(varName) != variables.end()) {
                    numberStack.push(variables[varName]);
                } else {
                    throw RPNException("变量错误: 变量 '" + varName + "' 未定义");
                }
            } else if (processedToken == "pi" || processedToken == "PI") {
                // 数学常数 π
                numberStack.push(3.141592653589793);
            } else if (processedToken == "e" || processedToken == "E") {
                // 数学常数 e
                numberStack.push(2.718281828459045);
            } else {
                throw RPNException("语法错误: 未知操作符或命令 '" + t + "'");
            }
        }
    }
    
    // 显示历史记录
    void showHistory() const {
        if (history.empty()) {
            std::cout << "无历史记录" << std::endl;
        } else {
            std::cout << "最近10条历史记录:" << std::endl;
            for (size_t i = 0; i < history.size(); i++) {
                std::cout << i + 1 << ": " << history[i] << std::endl;
            }
        }
    }
    
    // 批量计算
    void batchCalculate(const std::string& filename) {
        std::ifstream file(filename);
        if (!file.is_open()) {
            throw RPNException("文件错误: 无法打开文件 '" + filename + "'");
        }
        
        std::string line;
        int lineNum = 0;
        std::cout << "开始批量计算..." << std::endl;
        
        while (std::getline(file, line)) {
            lineNum++;
            if (line.empty() || line[0] == '#') continue; // 跳过空行和注释
            
            std::cout << "\n[" << lineNum << "] " << line << ": ";
            
            try {
                calculate(line);
                if (!numberStack.empty()) {
                    std::cout << "结果: " << std::setprecision(10) << numberStack.top();
                }
            } catch (const RPNException& e) {
                std::cout << "错误: " << e.what();
            } catch (...) {
                std::cout << "未知错误";
            }
        }
        
        std::cout << "\n批量计算完成" << std::endl;
        file.close();
    }
    
    // 获取当前结果（栈顶）
    double getResult() const {
        if (numberStack.empty()) {
            throw RPNException("栈空错误: 无计算结果");
        }
        return numberStack.top();
    }
};

// 帮助信息
void showHelp() {
    std::cout << "==========================================" << std::endl;
    std::cout << "        RPN计算器 - 帮助信息" << std::endl;
    std::cout << "==========================================" << std::endl;
    std::cout << "基本操作:" << std::endl;
    std::cout << "  +        加法" << std::endl;
    std::cout << "  -        减法" << std::endl;
    std::cout << "  *        乘法" << std::endl;
    std::cout << "  /        除法" << std::endl;
    std::cout << "  sqrt     平方根" << std::endl;
    std::cout << "  ^ 或 pow 幂运算" << std::endl;
    std::cout << "  sin      正弦" << std::endl;
    std::cout << "  cos      余弦" << std::endl;
    std::cout << "  tan      正切" << std::endl;
    std::cout << "  pi       圆周率π (3.14159...)" << std::endl;
    std::cout << "  e        自然常数e (2.71828...)" << std::endl;
    std::cout << std::endl;
    std::cout << "高级功能:" << std::endl;
    std::cout << "  fib      斐波那契数列 (fib n)" << std::endl;
    std::cout << "  pascal   杨辉三角 (pascal n)" << std::endl;
    std::cout << "  =var     变量赋值 (5 =x 将5存入x)" << std::endl;
    std::cout << "  $var     使用变量 ($x 取出x的值)" << std::endl;
    std::cout << std::endl;
    std::cout << "栈操作:" << std::endl;
    std::cout << "  swap     交换栈顶两个元素" << std::endl;
    std::cout << "  dup      复制栈顶元素" << std::endl;
    std::cout << "  drop     丢弃栈顶元素" << std::endl;
    std::cout << "  clear    清空栈" << std::endl;
    std::cout << "  show     显示栈内容" << std::endl;
    std::cout << "  history  显示历史记录" << std::endl;
    std::cout << std::endl;
    std::cout << "命令:" << std::endl;
    std::cout << "  help     显示此帮助" << std::endl;
    std::cout << "  batch    批量计算模式 (batch 文件名)" << std::endl;
    std::cout << "  q        退出程序" << std::endl;
    std::cout << "==========================================" << std::endl;
    std::cout << "示例:" << std::endl;
    std::cout << "  5 5 +           -> 10" << std::endl;
    std::cout << "  2 3 * 4 5 * +   -> 26" << std::endl;
    std::cout << "  9 sqrt          -> 3" << std::endl;
    std::cout << "  2 3 ^           -> 8" << std::endl;
    std::cout << "  5 fib           -> 5 (第5个斐波那契数)" << std::endl;
    std::cout << "  3 pascal        -> 显示第3行杨辉三角" << std::endl;
    std::cout << "  5 =x $x $x *    -> 25" << std::endl;
    std::cout << "  _5              -> -5 (使用_表示负数)" << std::endl;
    std::cout << "==========================================" << std::endl;
}

// 主函数
int main(int argc, char* argv[]) {
    RPNCalculator calc;
    
    // 处理命令行参数
    if (argc > 1) {
        std::string arg = argv[1];
        if (arg == "--batch" || arg == "-b") {
            if (argc > 2) {
                try {
                    calc.batchCalculate(argv[2]);
                } catch (const RPNException& e) {
                    std::cerr << "批量计算错误: " << e.what() << std::endl;
                    return 1;
                }
                return 0;
            } else {
                std::cerr << "用法: " << argv[0] << " --batch 文件名" << std::endl;
                return 1;
            }
        } else if (arg == "--help" || arg == "-h") {
            showHelp();
            return 0;
        } else if (arg == "--version" || arg == "-v") {
            std::cout << "RPN Calculator v1.0.0" << std::endl;
            return 0;
        }
    }
    
    // 交互模式
    std::cout << "==========================================" << std::endl;
    std::cout << "        RPN计算器 - 交互模式" << std::endl;
    std::cout << "==========================================" << std::endl;
    std::cout << "输入 'help' 查看帮助, 'q' 退出" << std::endl;
    
    std::string input;
    while (true) {
        std::cout << "\n> ";
        if (!std::getline(std::cin, input)) {
            break;
        }
        
        if (input == "q" || input == "quit" || input == "exit") {
            std::cout << "再见!" << std::endl;
            break;
        }
        
        if (input == "help") {
            showHelp();
            continue;
        }
        
        if (input.empty()) {
            continue;
        }
        
        // 检查是否为批量计算命令
        if (input.substr(0, 5) == "batch") {
            std::string filename = input.substr(6);
            if (!filename.empty()) {
                try {
                    calc.batchCalculate(filename);
                } catch (const RPNException& e) {
                    std::cout << "错误: " << e.what() << std::endl;
                }
            } else {
                std::cout << "用法: batch 文件名" << std::endl;
            }
            continue;
        }
        
        try {
            calc.calculate(input);
            if (calc.size() > 0) {
                std::cout << "结果: " << std::setprecision(10) << calc.getResult() << std::endl;
            } else {
                std::cout << "操作完成" << std::endl;
            }
        } catch (const RPNException& e) {
            std::cout << "错误: " << e.what() << std::endl;
        } catch (...) {
            std::cout << "未知错误" << std::endl;
        }
    }
    
    return 0;
}
