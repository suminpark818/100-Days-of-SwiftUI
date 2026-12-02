# Day 2 – How to join strings together | 문자열 합치기

> 📅 2026-12-02
> 🔗 [100 Days of SwiftUI – Day 2](https://www.hackingwithswift.com/100/swiftui/2)

## 📌 Summary | 요약
- Two ways to combine strings: **`+`** and **string interpolation `\()`**.
- 문자열을 합치는 방법은 두 가지: **`+`** 연산자와 **문자열 보간 `\()`**.
- `+` is simple but wasteful when joining many strings, and can't join `Int` with `String`.
- `+`는 간단하지만 여러 개를 합치면 비효율적이고, `Int`와 `String`은 합칠 수 없다.
- String interpolation is faster, easier to read, and works with any type.
- 문자열 보간은 더 빠르고 읽기 쉬우며, 어떤 타입이든 넣을 수 있다.

## 📖 Key Concepts | 핵심 개념

### 1. Joining with `+` | `+`로 합치기
```swift
let firstPart = "Hello, "
let secondPart = "world!"
let greeting = firstPart + secondPart   // "Hello, world!"

let people = "Haters"
let action = "hate"
let lyric = people + " gonna " + action
print(lyric)   // Haters gonna hate
```
- You can use `+` as many times as you need. `+=` also works for strings.
  `+`는 여러 번 쓸 수 있고, `+=`로 문자열을 이어 붙일 수도 있다.

### 2. Operator overloading | 연산자 오버로딩
- The same operator means different things depending on the type.
  같은 연산자라도 타입에 따라 다른 동작을 한다.

| Type | `+` does… | 의미 |
|---|---|---|
| `Int` / `Double` | Adds numbers | 숫자 더하기 |
| `String` | Joins strings | 문자열 이어 붙이기 |

### 3. Why `+` can be wasteful | `+`가 비효율적인 이유
```swift
let luggageCode = "1" + "2" + "3" + "4" + "5"
```
- Swift can't join them all at once — it joins two at a time:
  Swift는 한 번에 합치지 못하고 두 개씩 차례로 합친다:
  `"1"+"2"` → `"12"` → `"123"` → `"1234"` → `"12345"`
- Temporary strings (`"12"`, `"123"`, `"1234"`) are created and thrown away.
  최종 결과에 쓰이지 않는 임시 문자열이 계속 만들어진다.

### 4. String interpolation `\()` | 문자열 보간
- Write a backslash, then put a variable/constant inside parentheses — similar to `\"`.
  `\"`처럼 백슬래시를 쓰고, 괄호 안에 변수나 상수 이름을 넣는다.

```swift
let name = "Taylor"
let age = 26
let message = "Hello, my name is \(name) and I'm \(age) years old."
print(message)   // Hello, my name is Taylor and I'm 26 years old.
```

### 5. Mixing `String` and `Int` | 문자열과 숫자 섞기
```swift
let number = 11

let missionMessage = "Apollo " + number + " landed on the moon."           // ❌ Error: String + Int
let missionMessage = "Apollo " + String(number) + " landed on the moon."   // ✅ works, but long
let missionMessage = "Apollo \(number) landed on the moon."                // ✅ best!
```
- `+` only joins the same types (String + String, Int + Int…).
  `+`는 같은 타입끼리만 쓸 수 있다.
- Interpolation pulls in integers, decimals, and more with no extra work.
  보간을 쓰면 정수, 소수 등을 별도 변환 없이 바로 넣을 수 있다.

### 6. Calculations inside interpolation | 보간 안에서 계산하기
```swift
print("5 x 5 is \(5 * 5)")   // 5 x 5 is 25
```

### `+` vs `\()` 비교
| | `+` | `\()` |
|---|---|---|
| Speed | Slower with many strings | Faster |
| 속도 | 많이 합치면 느림 | 빠름 |
| Other types | Needs `String()` conversion | Works directly |
| 다른 타입 | `String()` 변환 필요 | 바로 사용 가능 |
| Readability | Gets messy | Clean |
| 가독성 | 복잡해짐 | 깔끔함 |

## 🔍 Deep Dive | 보충 설명

### Why does Swift have string interpolation? | 문자열 보간은 왜 필요할까?
- Apps show information to users through strings — printed messages, button text, and more.
  앱은 출력 메시지, 버튼 텍스트 등 대부분의 정보를 문자열로 사용자에게 보여준다.
- We want **dynamic** strings with relevant data, not just static text.
  고정된 문자열이 아니라 **상황에 맞는 데이터가 들어간 문자열**이 필요하다.
- Interpolation injects custom data into a string **at runtime**.
  문자열 보간은 **실행 중에** 문자열의 일부를 원하는 데이터로 바꿔 넣는다.

```swift
var city = "Cardiff"
var message = "Welcome to \(city)!"   // Welcome to Cardiff!
```

- Here we could just type "Welcome to Cardiff!", but real apps need to show **real user data**, not text we typed ourselves.
  이 예제는 직접 써도 되지만, 실제 앱에서는 우리가 미리 쓴 글이 아니라 **실제 사용자 데이터**를 보여줘야 한다.
- Any type can go inside `\()` — and Swift's basic types (`String`, `Int`, `Bool`…) give great results.
  `\()` 안에는 어떤 타입이든 넣을 수 있고, 특히 기본 타입(`String`, `Int`, `Bool` 등)은 결과가 깔끔하다.

> 📎 More advanced: [Super-powered string interpolation in Swift 5.0](https://www.hackingwithswift.com/articles/178/super-powered-string-interpolation-in-swift-5-0)
> 문자열 보간의 고급 활용법이 궁금하면 위 글을 참고.

## 💡 What I Learned | 배운 점
- Prefer string interpolation `\()` over `+` for building strings.
- 문자열을 만들 땐 `+`보다 `\()`를 쓰자. 빠르고, 읽기 쉽고, 숫자도 바로 넣을 수 있다.

## ❓ Questions / Notes | 궁금한 점 & 메모
- 
