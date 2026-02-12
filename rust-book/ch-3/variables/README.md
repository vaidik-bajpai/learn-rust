# Chapter 3: Variables

## Variable Declarations

- **let keyword**  
  Declares immutable variables (default behavior). Use for values that won't change during execution.

- **mut keyword**  
  Makes variables mutable with `let mut`. Allows reassignment or modification after declaration.  
  Example: `let mut count = 0; count += 1;`

- **const keyword**  
  Creates compile-time constants that **never change**. Ideal for hardcoded values like configuration or magic numbers.  
  **Key rules**:  
  - Cannot use `mut` with `const`  
  - Must explicitly annotate the type  
  - Value must be computable at compile time  
  Example: `const MAX_SIZE: usize = 100;`

- **shadowing**  
  Reuses the same variable name multiple times in a scope. Creates a new variable, leaving the original unchanged. Useful for type transformations without `mut`.  

  ```rust
  fn main() {
      let x = 5;
      let x = x + 1;        // x = 6 (shadowed)
      
      {
          let x = x * 2;    // x = 12 (inner scope shadow)
          println!("Inner scope x: {x}");
      }
      
      println!("Outer scope x: {x}");  // x = 6
  }

**key difference between `mut` and `shadowing`**
  - `mut` keyword cannot mutate the type of the variable while `shadowing` can.
  `mut`
  ```rust
    // this code throws a conpilation error: mismatched types.
    // showing that indeed mut cannot mutate the type of the variables.
    fn main() {
        let mut x = "    ";
        x = x.len();
    }
  ```
  `shadowing`
  ```rust
    fn main() {
        let x = "    ";
        let x = x.len();
        println!("printing the length of x: {}", x);
    }
  ```