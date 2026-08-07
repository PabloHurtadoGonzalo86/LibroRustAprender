# Chapter 2 — Programming a Guessing Game
# Acceptance contract for the command-line guessing-game exercise.
#
# Status: APPROVED by Pablo on 2026-08-07 (checkpoint C2 of CHECKPOINTS.md).
# The six scenarios below are now binding. Pablo may implement the exercise;
# Claude still never writes or edits the solution code or its tests.
#
# ---------------------------------------------------------------------------
# What is binding, and what is not
#
# BINDING: the @sN scenarios below. They define only the observable behaviour
# of the finished program.
# NOT BINDING: this header and the Feature description. They record rationale,
# testability constraints and research notes; they never prescribe functions,
# types, modules or a particular rand API.
#
# The Rust Book describes a secret integer in the inclusive range 1..=100,
# repeated guesses, lower/higher feedback, a win that exits, and non-numeric
# input that is ignored. This contract adds one deliberate boundary: EOF must
# terminate normally. Without it, a program that continues after every parse
# error can loop forever when stdin is redirected or closed.
#
# Randomness note: the contract does not require two runs to have different
# secrets. That is probabilistic, not a deterministic acceptance property. The
# way tests make the secret controllable is Pablo's design decision.
#
# Error paths: invalid textual guesses and EOF are covered below. A real OS
# read error must not be hidden with an unjustified unwrap/expect; its concrete
# handling is reviewed under C5, not dictated by this behavioural contract.
# ---------------------------------------------------------------------------

Feature: A finite command-line guessing game
  The program lets a player find a secret integer from 1 through 100.
  It gives directional feedback for numeric guesses, continues after malformed
  input, and exits after a win or normal end of standard input.

  @s1
  Scenario: Starting the game prompts the player without revealing the answer
    Given the game has started with its secret number hidden
    When the player reaches the first input prompt
    Then standard output contains "Guess the number!" followed by "Please input your guess."
    And standard output does not reveal the secret number

  @s2
  Scenario: A lower numeric guess receives lower feedback and another prompt
    Given a game whose hidden secret number is 42
    When the player enters "41"
    Then standard output reports "Too small!"
    And the game asks for another guess

  @s3
  Scenario: A higher numeric guess receives higher feedback and another prompt
    Given a game whose hidden secret number is 42
    When the player enters "43"
    Then standard output reports "Too big!"
    And the game asks for another guess

  @s4
  Scenario: A correct numeric guess wins and ends the game
    Given a game whose hidden secret number is 42
    When the player enters "42"
    Then standard output reports "You win!"
    And the program terminates with exit code 0

  @s5
  Scenario: A non-numeric guess is ignored and the next valid guess is accepted
    Given a game whose hidden secret number is 42
    When the player enters "not a number" and then enters "42"
    Then the malformed guess produces no lower, higher, or win feedback
    And the game asks for another guess
    And standard output later reports "You win!"
    And the program terminates with exit code 0

  @s6
  Scenario: End of standard input terminates the unfinished game
    Given a game whose hidden secret number has not been guessed
    When standard input reaches end of file
    Then the program terminates without a panic with exit code 0
