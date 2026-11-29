class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        let chars = Array(s)
        var counts = [Int](repeating: 0, count: 26)
        var l = 0, best = 1

        for r in 0..<chars.count {

            // make sure we increment counts
            let rInd = Int(chars[r].asciiValue! - 65)
            counts[rInd] += 1


            // get window size and # of most character counts
            let windowSize = r - l + 1
            let mostChars = counts.max()!

            // Scoot l up if windowSize - mostChars is greater than k (invalid window)
            if k < (windowSize - mostChars) {
                // move l up
                let lInd = Int(chars[l].asciiValue! - 65)
                counts[lInd] -= 1
                l += 1
                continue
            } 
            best = max(best, windowSize)
        }

        return best
    }
}
