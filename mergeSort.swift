func mergeSort(_ arr: [Int]) -> [Int] {
    let n = arr.count
    if n <= 1 {
        return arr
    }
    let mid = n / 2
    let left = mergeSort(Array(arr.prefix(upTo: mid)))
    let right = mergeSort(Array(arr.suffix(from: mid)))
    return merge(left, right)
}

func merge(_ left: [Int], _ right: [Int]) -> [Int] {
    var leftPointer = 0
    var rightPointer = 0
    var result: [Int] = []
        
    while leftPointer < left.count && rightPointer < right.count {
        if left[leftPointer] < right[rightPointer] {
            result.append(left[leftPointer])
            leftPointer += 1
        } else {
            result.append(right[rightPointer])
            rightPointer += 1
        }
    }
    
    result.append(contentsOf: left.suffix(from: leftPointer))
    result.append(contentsOf: right.suffix(from: rightPointer))
    
    return result
}

print(mergeSort([2,5,1,3,10]))

