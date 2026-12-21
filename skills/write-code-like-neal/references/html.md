# HTML Code Style Guidelines

These apply anywhere markup gets written, including JSX and templates. For colors, type, and spacing, see `css.md`.

## The Rule of Cool
UX is king. The result has to look cool and feel good to use. Semantics, native elements, and accessibility are the right place to start, and they usually make the UX *better*: keyboard support, focus handling, and autofill all come for free.

Sometimes they are in real tension with the experience we're going for. When that happens, the rule of cool applies: build the cool thing. Then:

- Check that the tension is real. Most native elements can be styled heavily, so "the default looks ugly" is a reason to write CSS, not a reason to reach for a `<div>`.
- Keep whatever accessibility is free. A wild custom control can usually still have a label and work from the keyboard.
- Tell me what was traded away, so that it's a decision rather than an accident.

## Semantic Elements
Choose elements for what they *mean*, and use CSS for how they look.

- Use landmarks for page structure: `<header>`, `<nav>`, `<main>` (only one visible per page), `<aside>`, `<footer>`.
- Use `<article>` for content that stands on its own (a post, a comment, a product card) and `<section>` for a thematic group with a heading. If it's only a styling hook, `<div>` is the correct choice.
- Headings are an outline, not font sizes. Use one `<h1>` per page, and don't skip levels on the way down.
- `<a href>` goes somewhere, `<button>` does something. Never put a click handler on a `<div>` or `<span>` when one of these fits.
- Use lists for lists (`<ul>`, `<ol>`), and `<dl>` for label/value pairs.
- Use the specific element when there is one: `<time datetime>`, `<figure>` and `<figcaption>`, `<code>`, `<kbd>`, `<blockquote>`, `<address>`.
- Always use typed `<input>`'s where appropriate: email, password, number.
  - `type="number"` is for quantities: things you could count up or down, like an age or an item count. For digits that aren't a quantity, like ZIP codes, card numbers, and one-time codes, use `type="text"` with `inputmode="numeric"`. A number input can drop leading zeros, and scrolling can change its value.
- Keep nesting shallow. Every wrapper should have a job. Grid and flexbox have made most wrapper `<div>`s unnecessary.

```html
<!-- BAD - no keyboard support, no focus, not announced as a button, can't be opened in a new tab -->
<div class="button" onclick="save()">Save</div>
<span class="link" onclick="location.href='/reports'">Reports</span>

<!-- GOOD - all of that comes for free -->
<button type="button" id="save">Save</button>
<a href="/reports">Reports</a>
```

## Prefer Native Over Javascript
Before writing Javascript for an interaction, check whether the platform already does it. Native solutions are less code, load instantly, and handle edge cases that we'd forget about.

| Instead of | Use |
| --- | --- |
| A grid of `<div>`s for tabular data | `<table>` |
| A `.disabled` class and a guard in the click handler | The `disabled` attribute |
| A modal library with a hand-written focus trap | `<dialog>` and `showModal()` |
| Toggle state for an expandable section | `<details>` and `<summary>` (a shared `name` makes an accordion) |
| Click-outside handling for menus and popups | The `popover` attribute and `popovertarget` |
| Hand-written validation | `required`, `pattern`, `min`, `max`, `type="email"`, and `:user-invalid` for styling |
| A date picker or slider library | `<input type="date">`, `<input type="range">` |
| A lazy-loading script | `loading="lazy"` |
| Removing focus and clicks from a whole region | The `inert` attribute |

For newer features, check browser support against what the project targets. If the native version can't deliver the experience we want, see the rule of cool.

### Disabled Controls
A `disabled` control can't be focused, and its value isn't submitted with the form. Use `readonly` on a text input when the value should still be submitted. If the user might wonder why a control is disabled, say so in visible text nearby.

### Tables
Use `<table>` for data with rows and columns, and never for layout. Include `<thead>` and `<tbody>`, give header cells a `scope`, and use `<caption>` for the title.

```html
<table>
  <caption>Monthly spending</caption>
  <thead>
    <tr>
      <th scope="col">Category</th>
      <th scope="col">Total</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <th scope="row">Groceries</th>
      <td>$612.40</td>
    </tr>
  </tbody>
</table>
```

## Forms
- Use a real `<form>` with a submit handler, so that Enter works. Don't attach the logic to the button's click.
- Always set `type` on a `<button>`. The default is `submit`, which causes surprise submissions inside forms.
- Every input needs a `<label>`. A placeholder is an example value, not a label, as it disappears when typing starts.
- Group related controls, especially radio buttons, with `<fieldset>` and `<legend>`.
- Set `autocomplete`, the right `type`, and `inputmode`. Autofill and the correct mobile keyboard are some of the cheapest UX wins available.
- Put error messages next to their field and connect them with `aria-describedby`. Set `aria-invalid="true"` on the field while it's in error.
- Never block pasting, especially into password and one-time code fields.

```html
<label for="email">Email</label>
<input id="email" name="email" type="email" autocomplete="email" required aria-describedby="email-error" />
<p id="email-error"></p>
```

## ARIA
ARIA fills the gaps that semantic HTML leaves. It changes what a screen reader announces and nothing else: `role="button"` doesn't add focus or keyboard behavior. Wrong ARIA is worse than none.

- Use `aria-label` when a control has no visible text, such as an icon button. Hide the icon itself with `aria-hidden="true"`.
- When there is visible text, let it be the label. If it lives in another element, point to it with `aria-labelledby` rather than duplicating it.
- If a page has several of the same landmark, label each one (e.g. `<nav aria-label="Breadcrumbs">`).
- Don't put `aria-label` on a plain `<div>` or `<span>`. Without a role, screen readers may ignore it.
- Don't restate what the element already says, as in `<nav role="navigation">` or `<button aria-label="Save button">Save</button>`.
- Keep state attributes such as `aria-expanded`, `aria-pressed`, and `aria-current="page"` in sync with the UI, and style from them. One source of truth beats a parallel `.is-active` class.
- Announce changes that happen away from the user's focus, like toasts and async results, with `role="status"`, or `role="alert"` if it's urgent.

```html
<button type="button" aria-label="Delete invoice">
  <svg aria-hidden="true"><!-- trash icon --></svg>
</button>
```

## Keyboard and Focus
- Everything that can be clicked should work from the keyboard. Native elements already do.
- Never remove a focus outline without replacing it. Style `:focus-visible` so that it looks like part of the design.
- Keep DOM order the same as visual order, and don't use a `tabindex` above `0`.
- `<dialog>` and `popover` manage focus for you. If you build your own, move focus in when it opens and back to the trigger when it closes.

## Images and Media
- Every `<img>` gets an `alt`. Describe what the image conveys, and use `alt=""` if it's decorative.
- Set `width` and `height` so that the page doesn't jump as images load. Layout shift feels cheap.
- Use `loading="lazy"` below the fold, but never on the main image at the top of the page.
- Use inline `<svg>` with `currentColor` for icons, so that they follow the text color.
- Autoplaying video must be `muted` and `playsinline`. Give the user a way to pause it.

## Document Basics
Every page starts with these:

```html
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="color-scheme" content="light dark" />
    <title>Invoices - Acme</title>
  </head>
  <body>
    <!-- header, main, footer -->
  </body>
</html>
```

- Never disable zoom with `user-scalable=no` or `maximum-scale`.
- Load scripts with `type="module"` or `defer`, so that they don't block rendering.
- Keep behavior and styling out of the markup. No inline `onclick`, and no inline `style` except to pass a dynamic value as a custom property (e.g. `style="--progress: 40%"`).

## Precedence
These are defaults for when no stronger direction is given. Always defer to explicit user instructions or an existing design system or component library in the project over these defaults.
