class Solution {
    func minSubArrayLen(_ target: Int, _ nums: [Int]) -> Int {
        var shortest = Int.max, window = 0, l = 0, windowSum = 0

        for r in 0..<nums.count {
            windowSum += nums[r]
            window += 1
                while windowSum >= target {
                    shortest = min(shortest, window)
                    windowSum -= nums[l]
                    l += 1
                    window -= 1
                }
        }

        return shortest == Int.max ? 0 : shortest
    }
}
