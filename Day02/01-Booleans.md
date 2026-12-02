# Day 2 – How to store truth with Booleans | 불리언으로 참/거짓 저장하기

> 📅 2026-12-02
> 🔗 [100 Days of SwiftUI – Day 2](https://www.hackingwithswift.com/100/swiftui/2)

## 📌 Summary | 요약
- A **Boolean (`Bool`)** stores only `true` or `false`.
- **불리언(`Bool`)**은 `true` 또는 `false` 두 값만 저장한다.
- `!` means "not" and flips a Boolean's value.
- `!`는 "not(아니다)"이라는 뜻으로, 불리언 값을 반대로 뒤집는다.
- `toggle()` also flips the value, with less code.
- `toggle()`도 값을 뒤집으며, 코드가 더 짧다.

## 📖 Key Concepts | 핵심 개념

### 1. What is a Boolean? | 불리언이란?
- Named after **George Boole**, an English mathematician who studied logic.
  논리학을 연구한 영국 수학자 **조지 불(George Boole)**의 이름에서 왔다.
- We've already seen Booleans: `hasSuffix()` and `isMultiple(of:)` return `true` or `false`.
  이미 본 적이 있다: `hasSuffix()`, `isMultiple(of:)`의 결과가 바로 `true`/`false`.

```swift
let filename = "paris.jpg"
print(filename.hasSuffix(".jpg"))   // true

let number = 120
print(number.isMultiple(of: 3))     // true
```

### 2. Creating Booleans | 불리언 만들기
```swift
let goodDogs = true
let gameOver = false

let isMultiple = 120.isMultiple(of: 3)   // from other code → true
```
- Give an initial value of `true` or `false`, or use code that results in one.
  초기값으로 `true`/`false`를 직접 넣거나, 결과가 `true`/`false`인 코드를 넣으면 된다.

### 3. No arithmetic, but `!` (not) | 산술 연산은 없고 `!`가 있다
- Booleans have no `+` or `-` — what would `true + true` be?
  불리언에는 `+`, `-` 같은 연산자가 없다. `true + true`는 뭘까? 🤔
- `!` flips the value: `true` → `false`, `false` → `true`.
  `!`는 값을 뒤집는다.

```swift
var isAuthenticated = false
isAuthenticated = !isAuthenticated
print(isAuthenticated)   // true

isAuthenticated = !isAuthenticated
print(isAuthenticated)   // false
```

### 4. `toggle()` | 값 뒤집기
```swift
var gameOver = false
print(gameOver)   // false

gameOver.toggle()
print(gameOver)   // true
```
- Same result as `!`, but shorter — very handy in complex code.
  `!`와 결과는 같지만 더 짧아서, 코드가 복잡할 때 특히 유용하다.

| Way | Code | 비고 |
|---|---|---|
| `!` | `gameOver = !gameOver` | 변수 이름을 두 번 씀 |
| `toggle()` | `gameOver.toggle()` | 더 짧고 읽기 쉬움 |

> ⚠️ `toggle()` changes the value, so it only works with `var`.
> `toggle()`은 값을 바꾸므로 `var`에서만 쓸 수 있다.

## 💡 What I Learned | 배운 점
- `Bool` is the 4th basic type: `String`, `Int`, `Double`, `Bool`.
- 값을 뒤집을 땐 `!` 또는 `toggle()`, 짧게 쓰려면 `toggle()`.

## ❓ Questions / Notes | 궁금한 점 & 메모
- 
