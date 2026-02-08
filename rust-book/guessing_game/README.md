# Concepts learnt in this tutorial

- [x] Taking inputs in a rust program (io library)
- [x] Printing to the console (using println macro)
- [x] Creating mutable variables (usage of mut keyword)
- [x] Typecasting and shadowing
```rust
use std::io;

fn main() {
    // creating a mutable variable
    let mut guess = String::new();

    println!("Please enter a number: ");

    // taking input from the user
    io::stdin()
        .read_line(&mut guess)
        .expect("Please enter a number");

    // typecasting the variable and using shadowing
    let guess:u32 = guess.trim().parse().expect("guess must only be a number");

    // printing the input    
    println!("you have guessed {}", guess);
}
```

- [x] Generating a random number
- [x] making use of `match` and `arms` pattern
- [x] Using loops
- [x] Leant about `Result` type.

## Jargon

1. **Shadowing**  
   When we can make use of the same variable name with a different type later in the code.

2. **Traits**  
   Shared behavior across types—like interfaces. Define common methods any type can implement.
   Example: rand::Rng, Rng is a trait.

3. **Arm**  
   An arm consists of a pattern to match against. It is used in conjunction with the `match` function.

