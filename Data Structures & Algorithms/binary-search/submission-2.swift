class Solution {
    func search(_ nums: [Int], _ target: Int) -> Int {
        var left = 0, right = nums.count

        while left < right {
            let middle = left + (right - left) / 2
            if nums[middle] > target { 
                right = middle
            } else {
                left = middle + 1
            }
        }
        return (left > 0 && nums[left-1] == target) ? left - 1 : -1
    }
}
