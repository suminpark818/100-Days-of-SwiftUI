//
//  Day02.swift
//  100 Days of SwiftUI – Day 2
//  Booleans, String Interpolation, and Checkpoint 1
//  불리언, 문자열 보간, 체크포인트 1
//

import Playgrounds
import Cocoa

#Playground {

    // MARK: - 1. Booleans we've already seen | 이미 본 불리언

    let filename = "paris.jpg"
    print(filename.hasSuffix(".jpg"))       // true

    let number = 120
    print(number.isMultiple(of: 3))         // true

    // MARK: - 2. Creating Booleans | 불리언 만들기

    let goodDogs = true
    let isMultiple = 120.isMultiple(of: 3)  // true – from other code | 다른 코드의 결과로 만들기

    // MARK: - 3. ! (not) | 값 뒤집기

    var isAuthenticated = false
    isAuthenticated = !isAuthenticated
    print(isAuthenticated)                  // true
    isAuthenticated = !isAuthenticated
    print(isAuthenticated)                  // false

    // MARK: - 4. toggle() | 값 뒤집기 (더 짧게)

    var gameOver = false
    print(gameOver)                         // false
    gameOver.toggle()
    print(gameOver)                         // true

    // MARK: - 5. Joining strings with + | +로 문자열 합치기

    let firstPart = "Hello, "
    let secondPart = "world!"
    let greeting = firstPart + secondPart
    print(greeting)                         // Hello, world!

    let people = "Haters"
    let action = "hate"
    let lyric = people + " gonna " + action
    print(lyric)                            // Haters gonna hate

    // Creates temporary strings "12", "123" along the way – wasteful
    // 중간에 "12", "123" 같은 임시 문자열이 만들어져 비효율적
    let luggageCode = "1" + "2" + "3" + "4"
    print(luggageCode)                      // 1234

    // MARK: - 6. String interpolation | 문자열 보간 \()

    let name = "Taylor"
    let age = 26
    let message = "Hello, my name is \(name) and I'm \(age) years old."
    print(message)                          // Hello, my name is Taylor and I'm 26 years old.

    let missionNumber = 11
    // let missionMessage = "Apollo " + missionNumber + " landed on the moon."  // ❌ Error: String + Int
    let missionMessage = "Apollo \(missionNumber) landed on the moon."
    print(missionMessage)                   // Apollo 11 landed on the moon.

    print("5 x 5 is \(5 * 5)")              // 5 x 5 is 25 – calculations work too | 계산도 가능

    // MARK: - 7. Checkpoint 1 – Celsius → Fahrenheit | 섭씨 → 화씨

    let celsius = 34.0                      // Double, not Int | 소수로 저장
    let fahrenheit = celsius * 9 / 5 + 32
    print("\(celsius)°C is \(fahrenheit)°F") // 34.0°C is 93.2°F
}
