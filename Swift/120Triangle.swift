class Solution {
    func minimumTotal(_ triangle: [[Int]]) -> Int {
        // start with bottom row
        var dp = triangle[triangle.count - 1]

        // go from 2nd to bottom row upwards
        for r in stride(from: triangle.count - 2, through: 0, by: -1) {
            for c in 0..<triangle[r].count {
                // update dp[c] with the current spot + the minimum between the position below and to the right
                dp[c] = triangle[r][c] + min(dp[c], dp[c + 1])
            }
        }

        return dp[0]

    }
}
