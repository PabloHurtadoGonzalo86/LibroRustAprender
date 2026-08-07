fn print_hello(message: &str) -> String {
    message.to_string()
}


fn main() {
    let message: &str = "Hello World!";
    println!("{}", print_hello(message));
}
