 func removeDuplicates(_ s: String) -> String {
        // your code
        var stack = [Character]()
        
        for c in s {
            if let top = stack.last {
                if top == c {
                    stack.removeLast()
                    continue
                }
            }
            stack.append(c)
        }
        
        return String(stack)
    }
