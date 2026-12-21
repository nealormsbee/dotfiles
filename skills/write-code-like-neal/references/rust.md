# Rust Code Style Guidelines

**Conventions** are what the Rust community and its tooling expect. **Preferences** are my own taste, for the places where good Rust code can go either way. If the two ever disagree, conventions win.

# Preferences

## Iterator Chains
Prefer a chain of iterator methods to a loop that builds up a mutable value.

```rust
// BAD
let mut total = 0;
for order in orders {
    if !order.is_paid {
        continue;
    }
    total += order.cents;
}

// GOOD
let total: u32 = orders
    .iter()
    .filter(|order| order.is_paid)
    .map(|order| order.cents)
    .sum();
```

Use a `for` loop when the point is the side effects. If a closure grows past a few lines, give it a name by pulling it out into a function.

## Errors
Choose the error type based on how well we know the ways that an operation can fail.

**A small, known set of failures:** use an enum, so that callers can match on it. Derive it with `thiserror`.

```rust
#[derive(Debug, thiserror::Error)]
pub enum ConfigError {
    #[error("read config from {path}")]
    Read {
        path: PathBuf,
        source: std::io::Error,
    },
    #[error("parse config")]
    Parse(#[from] toml::de::Error),
}
```

**Many failures, or unknown ones:** use `anyhow::Result`. This is usually the case for application code, where the error is going to be reported rather than matched on.

```rust
fn load_config(path: &Path) -> anyhow::Result<Config> {
    let text =
        fs::read_to_string(path).with_context(|| format!("read config from {}", path.display()))?;
    toml::from_str(&text).context("parse config")
}
```

Either way, build a context stack:

- Add context at each step on the way up. Say what was being attempted, without filler like "failed to".
- Handle an error once: return it or log it, never both.
- Print the whole stack at the top. With `anyhow`, that's `{error:#}`.

## Ownership
Default to owned values, and clone when it keeps the code simple. A struct that owns its data is easier to write, move, and store than one with lifetimes.

Switch to borrowing when the copy matters:

- The environment is short on resources.
- The code is a known bottleneck.
- The operation may be repeated an unbounded number of times.

```rust
// Default
struct Report {
    title: String,
}

// When it matters
struct ReportView<'a> {
    title: &'a str,
}
```

This is about what we store and return. Function parameters that only read should still borrow, as that costs nothing: take `&str` over `String`, and `&[T]` over `Vec<T>`.

## Newtypes
Wrap a primitive when it makes a signature self-documenting, or stops two values from being swapped by accident.

```rust
// BAD - which account is which, and is that dollars or cents?
fn transfer(from: u64, to: u64, amount: u64) {}

// GOOD
fn transfer(from: AccountId, to: AccountId, amount: Cents) {}
```

Don't wrap a value when the type only restates the parameter's role. `fn add(x: Addend, y: Addend)` says nothing that `fn add(x: i64, y: i64)` doesn't.

## Start Concrete, Abstract Later
Introduce a trait or a generic parameter the first time we need the same operations on multiple similar types, and not before.

## Tests
Group cases that exercise the same behavior into one table-driven test, named after the thing being tested. Include the input in the failure message. Write separate tests when the cases don't belong together.

```rust
#[test]
fn slugify_normalizes_text() {
    let cases = [("a b", "a-b"), ("a, b!", "a-b")];
    for (input, want) in cases {
        assert_eq!(slugify(input), want, "input: {input:?}");
    }
}
```

# Conventions

## Panics
- Don't use `unwrap()` outside of tests and examples. Use `?`.
- If a failure is truly impossible, use `expect()` with the reason: `.expect("regex is a valid literal")`.

## Types and Matching
- Use enums to make invalid states impossible to represent, rather than a struct full of `Option`s and `bool`s.
- List every variant when matching on our own enums. A `_` arm hides the places that need updating when a variant is added.
- Use `let ... else` for early returns.
- Derive `Debug` on almost everything, and other traits as needed.

## Async
- Don't make a function `async` unless it awaits something.
- Never block inside async code. Move blocking work to `spawn_blocking`.
- Don't hold a `std::sync::Mutex` guard across an `.await`.

## Everything Else
- Code must pass `cargo fmt` and `cargo clippy` without warnings. Explain any `#[allow(...)]` with a comment.
- Use `///` doc comments on public items, with `# Errors` and `# Panics` sections where they apply.
- Keep unit tests in a `#[cfg(test)] mod tests` at the bottom of the file, and integration tests in `tests/`.
- Avoid `unsafe`. If it's unavoidable, keep it small and explain why it's sound in a `// SAFETY:` comment.
- Keep visibility as narrow as possible. Prefer `pub(crate)` over `pub` for internals.
