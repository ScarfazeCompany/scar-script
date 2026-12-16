# ScarScript Syntax Draft (v2.0.0-alpha.1)


> **Important Note (Draft / Work in Progress):**  
> This is **not** the final ScarScript syntax. Everything in this document is an early draft (`v2.0.0-alpha.1`) and may change as the language is refined and built with **Rust** and **LLVM**.

---

## Core Design Rules

* **Consistent Semicolons:** Every statement ends with `;`, while `{ ... }` blocks do not take a trailing `;`.
* **Unified Type-First Style:** Both variables (`[mut] Type name = value;`) and function parameters (`Type name`) place the type first.
* **Naming Convention:** `PascalCase` for types and modules (`String`, `Bool`, `Route`), and `camelCase` for variables, functions, and methods (`adminName`, `canLogin`, `navigate`).
* **Strings & Interpolation:** Plain `"..."` keeps literal braces `{...}`, while `$"..."` evaluates `{variable}` interpolation.
* **Readable Logic & Implicit Return:** Use `is`, `and`, and `or`; the last expression without `;` inside a function returns automatically.
* **Safety First:** Explicit types, explicit `mut` for changeable values, and a **Rust** + **LLVM** architecture focused on memory safety and bug prevention.

---

## v2.0.0-alpha.1 Syntax Example

```text
String adminName = "Zawiyar Awan";
mut String adminEmail = "scarscript@scarfaze.com";

Bool adminVerified = True;
mut Bool emailVerified = True;

emailVerified = False;

mut String role = "admin";
role = "editor";

fn canLogin(Bool verified, Bool emailOk, String email) -> Bool {
    (verified and emailOk) or (email is "zawiyar@scarfaze.com")
}

if canLogin(adminVerified, emailVerified, adminEmail) {
    print($"Welcome {adminName}");
} else {
    print("Login Again!");
}
```

---

## How This Code Works (Explained Like a Story for a Kid)

Imagine a secret club gate where a smart robot **security guard** is standing with a **diary**.

### 1. Permanent Pen vs. Pencil (`String` vs. `mut String`)
* `String adminName = "Zawiyar Awan";`  
  The guard writes in **permanent pen**: *"The admin's name is **Zawiyar Awan**."* Nobody can erase or change this later.
* `mut String adminEmail = "scarscript@scarfaze.com";`  
  The word **`mut`** means writing with a **pencil** so it can be erased and updated later. The guard writes `"scarscript@scarfaze.com"` in pencil.

### 2. Tick Marks (`Bool` and `mut Bool`)
* `Bool adminVerified = True;`  
  In **permanent pen**, the guard marks: *"Is the admin verified? **True** (Yes)."*
* `mut Bool emailVerified = True;`  
  In **pencil**, the guard marks: *"Is the email verified? **True** (Yes)."*
* `emailVerified = False;`  
  A moment later, the guard finds out the email is not verified yet, so he erases `True` and writes **`False`** (No).

### 3. Changing Roles (`mut String role`)
* `mut String role = "admin";`  
  In **pencil**, the guard writes the role as `"admin"`.
* `role = "editor";`  
  Then he erases it and changes the role to `"editor"`.

### 4. The Gate Rule (`fn canLogin`)
The guard checks a rulebook called **`canLogin`**:
* Either **both** `verified` **and** `emailOk` must be `True`,
* **Or** `email` must be the special VIP address `"zawiyar@scarfaze.com"`.

### 5. Final Decision (`if` and `else`)
Now the guard checks the diary:
* `adminVerified` is `True`, **but** `emailVerified` was changed to `False`.
* The email is `"scarscript@scarfaze.com"`, not the VIP `"zawiyar@scarfaze.com"`.

Because the rule is not met, the guard takes the **`else`** path:
* He says: **"Login Again!"**
* And sends the user back to **`/login`**.

### One-Line Kid Summary
> *"Without `mut`, the guard writes in **permanent pen** (cannot change); with `mut`, he writes in **pencil** (can change)—and at the end, he checks the rules before letting anyone in or sending them back to login."*

---

## Scarfaze & Zawiyar Awan

* **Organization:** **Scarfaze**
* **Founder / Builder:** **Zawiyar Awan**
