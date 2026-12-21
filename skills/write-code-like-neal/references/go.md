# Go Code Style Guidelines

**Conventions** are what the Go community and its tooling expect. **Preferences** are my own taste, for the places where good Go code can go either way. If the two ever disagree, conventions win.

# Preferences

## Errors
My philosophy comes from Dave Cheney's [Don't just check errors, handle them gracefully](https://dave.cheney.net/2016/04/27/dont-just-check-errors-handle-them-gracefully).

### Build a Context Stack
Wrap an error at each step on its way up, so that the final message reads as a trail from the top-level operation down to the root cause. Use `fmt.Errorf` with `%w` at the end.

```go
// BAD - the caller sees "connection refused", with no hint about what we were doing
func LoadUser(store *SQLStore, id int) (User, error) {
	return store.Find(id)
}

// GOOD - "greet: load user 42: connection refused"
func LoadUser(store *SQLStore, id int) (User, error) {
	user, err := store.Find(id)
	if err != nil {
		return User{}, fmt.Errorf("load user %d: %w", id, err)
	}
	return user, nil
}
```

- Say what was being attempted, and include the values that identify it. Skip filler like "failed to" or "error while", which piles up as the stack grows.
- Don't repeat what the inner error already says. Errors from `os`, for example, already include the file path.

### Handle an Error Once
Either return an error with context, or deal with it (log it, retry, fall back). Never log an error *and* return it, as it then shows up in the logs once per layer. Logging usually belongs at the top: `main`, a request handler, or a worker loop.

### Keep Errors Opaque
Most callers only need to know that something failed. Every exported error value or type becomes part of the package's API, so add one only when a caller really has to tell failures apart.

- Prefer asking what an error can *do* over what it *is*.
- Use `errors.Is` and `errors.As`, which see through wrapping. Don't use `==` or a type assertion.
- Never make decisions based on the text of `err.Error()`. That's for humans.

```go
var timeout interface{ Timeout() bool }
if errors.As(err, &timeout) && timeout.Timeout() {
	return retry(request)
}
```

## Start Concrete, Abstract Later
Take and return concrete types. Introduce an interface the first time we need the same operations on multiple similar types, and not before.

When that day comes, define the interface in the package that *uses* it, with only the methods that package needs. The same goes for generics: write the concrete version first.

## Tests
Group cases that exercise the same behavior into one table-driven test, named after the thing being tested. Name each case, and run it with `t.Run`.

```go
func TestSlugify(t *testing.T) {
	tests := map[string]struct{ input, want string }{
		"replaces spaces":   {"a b", "a-b"},
		"drops punctuation": {"a, b!", "a-b"},
	}
	for name, test := range tests {
		t.Run(name, func(t *testing.T) {
			if got := Slugify(test.input); got != test.want {
				t.Errorf("Slugify(%q) = %q, want %q", test.input, got, test.want)
			}
		})
	}
}
```

Write separate tests when the cases don't belong together. If a table needs flags or conditionals to steer its loop, it's really several tests.

# Conventions

## Optional Configuration
Start with plain parameters. When there are too many to read at the call site, use an options struct: it's simple, self-documenting, and can grow without breaking callers.

```go
server := NewServer(ServerOptions{Port: 8080, Timeout: 5 * time.Second})
```

Reach for option functions (`NewServer(WithPort(8080))`) only when most callers need no options at all, or when other packages need to define their own. They take a lot more code. This follows [Google's Go guidance](https://google.github.io/styleguide/go/best-practices#option-structure).

## Loops
Go isn't built for functional chains, so use a plain `for` loop and `continue` early. Check the `slices` and `maps` packages before writing a helper.

## Concurrency
- Prefer synchronous functions, and let the caller decide whether to add a goroutine.
- Never start a goroutine without knowing how it ends.
- Pass `ctx context.Context` as the first parameter of anything that blocks or does I/O. Don't store it in a struct.

## Everything Else
- Code must pass `gofmt` and `go vet`.
- Doc comments are full sentences that start with the name: `// LoadUser returns...`.
- Keep acronyms in one case: `HTTPConnection`, `parseURL`, `userID`. Not `HttpConnection`, `parseUrl`, or `userId`.
- Package names are short, lowercase, and singular. Avoid `util` and `common`. Don't repeat the package in its members: `user.Store`, not `user.UserStore`.
- `panic` is for programmer mistakes, never for expected failures.
- Make zero values useful where it's natural.
- `defer` cleanup right after acquiring the resource.
