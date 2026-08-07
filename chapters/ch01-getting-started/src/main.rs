use ch01_getting_started::print_hello;

fn main() {
    let message: &str = "Hello, world!";
    println!("{}", print_hello(message));
}
