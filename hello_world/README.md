# Cargo commands

cargo commands to create, build, run and add dependencies to rust programs.

## Create a binary folder using cargo
```bash
cargo new <project_name>
```

## Build and run the project
```bash
cargo build
./target/debug/<project_name>
```

## Build and run in a single command
```bash
cargo run
```

## Adding dependencies
```bash
cargo add regex # or <name_of_the_dependency>
```