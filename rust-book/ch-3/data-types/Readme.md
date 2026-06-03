# Data Types
In this lecture I learned about **data types** in the Rust language.

## Scalar Types
These types represent a **single** value, such as integers, floating-point numbers, Booleans, and characters.

- **Integers**<br>
Integers are whole numbers without a fractional component. Rust supports two types: `signed` (represented by `i`) and `unsigned` (represented by `u`), available in various sizes.
  | Length                 | Signed | Unsigned |
  |------------------------|--------|----------|
  | 8-bits                 | `i8`   | `u8`     |
  | 16-bits                | `i16`  | `u16`    |
  | 32-bits                | `i32`  | `u32`    |
  | 64-bits                | `i64`  | `u64`    |
  | 128-bits               | `i128` | `u128`   |
  | Architecture-dependent | `isize`| `usize`  |

  Number literals that can be multiple numeric types allow a type suffix
  such as `57u8`.
  Number literals can also be separated using `_` to make the number easier
  to read, such as `1_000` which is the same as `1000`.

- **Integer literals**<br>

  | Number literals        | Example           |
  |------------------------|-------------------|
  | Decimal                | 98_222            |
  | Hex                    | 0xff              |
  | Octals                 | 0o77              |
  | Binary                 | 0b1111_0000       |
  | Byte (u8 only)         | b'A'              |

- **Integer Overflow**<br>
  u8 (0-255) overflows at 256. Behavior depends on build mode:
  
  Debug mode: Panics with error<br>
  Release mode: Wraps around (256 → 0, 257 → 1) using two's complement
  
  Safe handling methods:
  
  ```text
  wrapping_*     // Always wraps
  checked_*      // Returns None on overflow  
  overflowing_*  // Returns value + overflow flag
  saturating_*   // Clamps to min/max
  ```
  Example: u8::wrapping_add(255, 1) → 0 (always wraps)

