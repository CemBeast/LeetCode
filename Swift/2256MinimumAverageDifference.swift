class Solution {
    func minimumAverageDifference(_ nums: [Int]) -> Int {
        let n = nums.count
        var prefixArray = Array(repeating: 0, count: n + 1)
        var best = (index: -1, value: Int.max)

        for i in 0..<n {
            prefixArray[i + 1] = prefixArray[i] + nums[i]
        }
        
        for i in 0..<n {
            let leftSum = prefixArray[i + 1] - prefixArray[0]
            let rightSum = prefixArray[n] - prefixArray[i + 1]
            // left Nums = i + 1,  and Right nums = n - i - 1
            let leftAvg = Int(leftSum / (i + 1))
            var rightAvg = 0
            if rightSum != 0 {
                rightAvg = Int(rightSum / (n - i - 1))
            }

            let absDif = abs(leftAvg - rightAvg)
            if absDif < best.value {
                best = (i, absDif)
            }
        }


        return best.index
    }
}
