# Day 2 – Summary: Simple data | 요약: 기본 데이터

> 📅 2026-12-02
> 🔗 [100 Days of SwiftUI – Day 2](https://www.hackingwithswift.com/100/swiftui/2)

## 📌 Recap | 지금까지 배운 내용 정리

### 1. Constants & Variables | 상수와 변수
- `let` creates a constant, `var` creates a variable.
  `let`은 상수, `var`는 변수를 만든다.
- If you don't intend to change a value, use `let` → Swift helps you avoid mistakes.
  값을 바꿀 생각이 없으면 `let`을 쓰자 → Swift가 실수를 막아준다.

### 2. Strings | 문자열
- Hold text from short words to whole novels, including emoji and any world language.
  짧은 단어부터 소설 한 권까지, 이모지와 모든 언어를 담을 수 있다.
- Useful functionality: `count`, `uppercased()`
  유용한 기능: `count`, `uppercased()`
- `"..."` for one line, `"""..."""` for multiple lines.
  한 줄은 `"..."`, 여러 줄은 `"""..."""`.

### 3. Integers – `Int` | 정수
- Whole numbers, positive or negative.
  양수와 음수 모두 가능한 정수.
- Useful functionality: `isMultiple(of:)`
  유용한 기능: `isMultiple(of:)`

### 4. Decimals – `Double` | 소수
- Short for double-length floating-point number → can hold very large numbers.
  배정밀도 부동소수점 수 → 아주 큰 수도 저장할 수 있다.
- **Not 100% accurate** → don't use when exact precision is required, e.g. **money**.
  **100% 정확하지 않다** → **돈 계산**처럼 정확도가 꼭 필요할 땐 쓰지 말 것.

### 5. Operators | 연산자
- Arithmetic: `+`, `-`, `*`, `/`
  산술 연산자
- Compound assignment: `+=`, `-=`, `*=`, `/=` → modify variables directly.
  복합 할당 연산자 → 변수 값을 바로 수정.

### 6. Booleans – `Bool` | 불리언
- Stores a simple `true` / `false` state.
  `true` / `false` 상태를 저장한다.
- Flip it with `!` or `toggle()`.
  `!` 또는 `toggle()`로 값을 뒤집는다.

### 7. String interpolation | 문자열 보간
- `\()` places constants and variables into strings efficiently.
  `\()`로 상수와 변수를 문자열 안에 효율적으로 넣는다.

## 🗂️ Cheat Sheet | 한눈에 보기
| Type | Example | 설명 |
|---|---|---|
| `String` | `"Taylor"` | 텍스트 |
| `Int` | `26` | 정수 |
| `Double` | `3.14` | 소수 (돈 계산 ❌) |
| `Bool` | `true` | 참/거짓 |

```swift
let name = "Taylor"          // String
var age = 26                 // Int
let height = 1.78            // Double
var isSinger = true          // Bool

age += 1
isSinger.toggle()

print("\(name) is \(age) years old.")   // Taylor is 27 years old.
```

> 💬 It's a lot — and that's okay! You'll use all of this again and again until it becomes natural.
> 양이 많지만 괜찮다! 앱을 만들면서 계속 쓰다 보면 자연스럽게 익숙해진다.

## 💡 What I Learned | 배운 점
- 4 basic types: `String`, `Int`, `Double`, `Bool`
- `Double`은 정확하지 않으니 돈 계산에는 쓰지 말 것!

## ❓ Questions / Notes | 궁금한 점 & 메모
- 
