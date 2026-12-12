
class MinStack {
    private var stack: [(val: Int, min: Int)] 
    init() {
        stack = []
    }
    
    func push(_ value: Int) {
        if stack.isEmpty {
            stack.append((val: value, min: value))
        } else {
            stack.append((val: value, min: min(value, stack.last!.min)))
        }
    }
    
    func pop() {
        stack.removeLast()
    }
    
    func top() -> Int {
        return stack.last!.val
    }
    
    func getMin() -> Int {
        return stack.last!.min
    }
}

/**
 * Your MinStack object will be instantiated and called as such:
 * let obj = MinStack()
 * obj.push(value)
 * obj.pop()
 * let ret_3: Int = obj.top()
 * let ret_4: Int = obj.getMin()
 */
