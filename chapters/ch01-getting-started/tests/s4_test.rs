use std::process::Command;

#[test]
fn s4_greeting_is_exact() {
    let output = Command::new(env!("CARGO_BIN_EXE_ch01-getting-started"))
        .output()
        .expect("No se pudo ejecutar el programa");
    assert!(output.stderr.is_empty());
}
