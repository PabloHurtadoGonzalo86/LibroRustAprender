use std::process::Command;

#[test]
fn s2_greeting_is_exact() {
    let output = Command::new(env!("CARGO_BIN_EXE_ch01-getting-started"))
        .output()
        .expect("No se pudo ejecutar el programa");
    assert_eq!(output.stdout, b"Hello, world!\n");
}
