use ch01_getting_started::print_hello;

#[test]
fn s1_greeting_is_exact() {
    let result = print_hello();
    assert_eq!(result, "Hello, world!");
}
