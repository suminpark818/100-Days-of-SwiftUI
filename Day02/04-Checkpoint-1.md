# Day 2 – Checkpoint 1 | 체크포인트 1: 섭씨 → 화씨 변환

>  2026-12-02
> 🔗 [100 Days of SwiftUI – Day 2](https://www.hackingwithswift.com/100/swiftui/2)

## Goal | 목표
Write a playground that converts a temperature from **Celsius to Fahrenheit**.
섭씨(°C) 온도를 **화씨(°F)**로 바꾸는 플레이그라운드 코드를 작성한다.

1. Create a **constant** holding any temperature in Celsius.
   섭씨 온도를 담은 **상수**를 만든다.
2. Convert it to Fahrenheit: **× 9 → ÷ 5 → + 32**
   화씨로 변환한다: **9를 곱하고 → 5로 나누고 → 32를 더한다**
3. Print the result showing **both** Celsius and Fahrenheit values.
   섭씨와 화씨 값을 **둘 다** 보여주도록 출력한다.

### Formula | 공식
```
°F = °C × 9 ÷ 5 + 32
```

## Hints | 힌트
| # | Hint | 힌트 |
|---|---|---|
| 1 | Use `let` — e.g. `celsius` | `let`으로 상수 만들기, 이름은 `celsius` 추천 |
| 2 | Store as a decimal: `25.0`, not `25` | 소수(`Double`)로 저장하기: `25`가 아니라 `25.0` |
| 3 | `*` multiply, `/` divide | `*` 곱하기, `/` 나누기 |
| 4 | Use `\(someVariable)` for interpolation | 문자열 보간 `\()` 사용 |
| 5 | **Option + Shift + 8** → `°` (e.g. `25°F`) | **Option + Shift + 8**로 도(°) 기호 입력 |

>  Try building it yourself before reading hints or the solution — the course gets harder soon, so make sure the fundamentals are solid!

> 힌트나 정답을 보기 전에 직접 먼저 풀어보자. 곧 난이도가 올라가니 기초를 확실히 다져두기!

## My Solution | 내 풀이
```swift
    let celsius = 34.0// Double, not Int | 소수로 저장
    let fahrenheit = celsius * 9 / 5 + 32
    print("\(celsius)°C is \(fahrenheit)°F") // 34.0°C is 93.2°F
```

## 💡 What I Learned | 배운 점
- 

## ❓ Questions / Notes | 궁금한 점 & 메모
- 
