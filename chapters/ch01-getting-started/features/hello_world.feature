# Chapter 1 — Getting Started
# Acceptance contract for the "Hello, world!" exercise.
#
# Status: APPROVED by Pablo on 2026-08-05 (checkpoint C2 of CHECKPOINTS.md),
# as written, including the integration-test requirement for @s2-@s4. This
# contract is now binding. Implementation is Pablo's alone — see CLAUDE.md.
#
# ---------------------------------------------------------------------------
# What is binding, and what is not
#
# BINDING: the four @sN scenarios below. They pin observable behaviour only.
# NOT BINDING: the Feature description, which explains WHY the exercise is
#   shaped this way. It is rationale, not contract.
#
# Scope: this file covers only the Cargo half of the chapter — the crate that
# gets committed. The other half (compiling a throwaway main.rs by hand with
# rustc, to see the compiler without Cargo) produces nothing that is committed
# and therefore nothing to assert on. It is tracked in progress/current.md.
#
# Error paths: this exercise has none. The program takes no input, has no
# failure mode, and cannot be given bad data. Recording that explicitly here so
# that C4's "los casos límite y de error tienen su propio test" is answered in
# writing rather than left as an unmarked box: there are no error cases to test.
#
# Convention (see CLAUDE.md): this repository uses no BDD runner. Each @sN
# scenario is translated by hand into at least one Rust test whose name makes
# clear which scenario it covers. Verifying that mapping is checkpoint C4.
# @s1 is reachable only from a unit test inside src/main.rs; @s2, @s3 and @s4
# only from an integration test under tests/. They are kept as three separate
# scenarios because they assert three independent observables — a failure
# should say which one broke.
# ---------------------------------------------------------------------------

Feature: Hello, world! as a program that can actually be tested
  The first program in the book prints "Hello, world!" straight from main.
  A main that only calls println! cannot be asserted on by cargo test, so this
  exercise splits the program in two: a function that PRODUCES the greeting,
  and a main that only PRINTS what that function returns.

  That split is the point of the exercise. It is the first appearance of a rule
  that holds for every later chapter of this repository: logic is kept separate
  from input/output so that the logic can be tested directly, and the thin
  I/O layer is covered by running the real binary.

  @s1
  Scenario: The greeting is exactly the text the book asks for
    When the greeting is requested
    Then it is exactly "Hello, world!"

  @s2
  Scenario: The program prints the greeting on standard output
    Given the exercise binary has been built
    When it is run with no arguments
    Then its standard output is exactly the greeting followed by one LF byte (0x0A), not CRLF

  @s3
  Scenario: The program reports success to the operating system
    Given the exercise binary has been built
    When it is run with no arguments
    Then it terminates with exit code 0

  @s4
  Scenario: The program writes nothing to standard error
    Given the exercise binary has been built
    When it is run with no arguments
    Then its standard error is empty
