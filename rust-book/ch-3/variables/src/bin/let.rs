// This code does not compile, demonstrating 
// that variables in rust are immutable by default

fn main() {
    let x = 5;
    println!("The value of x is: {x}");
    x = 6;
    println!("The value of x is: {x}");
}