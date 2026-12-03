class Solution {
    func checkInclusion(_ s1: String, _ s2: String) -> Bool {
        var s1CharCount = Array(repeating: 0, count: s1.count - 1)
        var s2CharCount = Array(repeating: 0, count: s2.count - 1)
        let s1Arr = Array(s1), s2Arr = Array(s2), k = s1Arr.count

        for i in 0..<s1Arr.count {
            let charIndex = Int(s1Arr[i].asciiValue! - 97)
            s1CharCount[charIndex] += 1
        }

        for r in 0..<s2Arr.count {
            let charIndex = Int(s2Arr[r].asciiValue! - 97)
            s2CharCount[charIndex] += 1
        }
    }
}
