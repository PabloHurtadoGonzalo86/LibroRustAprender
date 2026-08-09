use rand::RngExt;
use std::io;

fn main() {
    let guessed_number = rand::rng().random_range(1..=100);

    println!("Adivina el número entre 1 y 100");

    loop {
        println!("Introduce tu suposición:");

        let mut guess = String::new();

        io::stdin()
            .read_line(&mut guess)
            .expect("No se pudo leer la línea");

        let guess: u32 = match guess.trim().parse() {
            Ok(num) => num,
            Err(_) => {
                println!("Por favor, introduce un número válido.");
                continue;
            }
        };

        match guess.cmp(&guessed_number) {
            std::cmp::Ordering::Less => println!("¡Demasiado bajo!"),
            std::cmp::Ordering::Greater => println!("¡Demasiado alto!"),
            std::cmp::Ordering::Equal => {
                println!("¡Felicidades! ¡Adivinaste el número!");
                break;
            }
        }
    }
}
