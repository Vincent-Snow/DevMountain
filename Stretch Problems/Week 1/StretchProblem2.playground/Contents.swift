//: Playground - noun: a place where people can play


//func numbers(x: Int, y: Int) {
//
//
//    for i in 0...y {
//        if i % x == 0 {
//            print(i)
//        }
//    }
//
//}
//numbers(4, y: 100)



/*func prime(y:  Int) {
for var i = 0; i < y; i++ {
var count = 0
for var x = 2; x < i; x++ {
if i % x == 0 {
count++
}
}
if count == 0 {
print(i)
}
}
}

prime(3000)*/
var primeArray: [Int] = []
var sum = 0
func primes(y:Int) -> Int {
    var isPrime = true
    for num in 3...y {
        isPrime = true
        for smallNum in 2..<num {
            if num % smallNum == 0 {
                isPrime = false
                break
            }
        }
         if isPrime {
           //primeArray.append(num)
            sum += num
            
        }
    }
    return sum
}
primes(2000000)




// 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55
//func fibonacci(y:Int) {
//    for i in 0...14 {
//      var x: Int
//    var

//  1 = 1 + 0
// 2 = 1 + 1
//3 = 2 + 1
//5 = 3 + 2
//x =
//}
//}
//var x = 1
//var y: Int
//var z: Int
//
////1 = 1 + 0
////2 = 1 + 1
////3 = 2 + 1
////5 = 3 + 2
//x = x + 1
//y = x + x
//z = y + x

