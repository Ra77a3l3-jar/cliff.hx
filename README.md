# cliff

Tree-sitter code folding for [Helix](https://github.com/helix-editor/helix/) (Steel plugin) — collapse functions, loops, and blocks to a single line, without ever touching your file.

> Folding is a pure view concern: the rope is never modified, so the language server always sees the full source. No phantom "undefined variable" errors, no corrupted state.

![cliff preview](.github/assets/preview.gif)

---

## Installation


> [!CAUTION]
> This plugin currently can be used only with the changes in my fork
> https://github.com/Ra77a3l3-jar/helix/tree/steel-folding, its currently
> a test so there could be some bugs

**1. Install the plugin-enabled fork of Helix** by following the instructions [here](https://github.com/mattwparas/helix/blob/steel-event-system/STEEL.md).

**2. Install cliff via forge:**

```sh
forge pkg install --git https://github.com/Ra77a3l3-jar/cliff.git
```

**3. Load the plugin** by adding this to your `init.scm`:

```scheme
(require "cliff/cliff.scm")
```

---

### Commands

| Command | Description |
|---|---|
| `:cliff-fold` | Fold the block whose opening or closing line the cursor is on |
| `:cliff-unfold` | Unfold the fold headed by the cursor's line |
| `:cliff-toggle` | Fold the block, or unfold it if the line already heads a fold |
| `:cliff-unfold-all` | Remove every fold in the current document |

### Keybindings (optional)

**`init.scm`:**
```scheme
(keymap (global)
  (normal
    (space
      (u
        (u ":cliff-toggle")
        (f ":cliff-fold")
        (o ":cliff-unfold")
        (a ":cliff-unfold-all")))))
```
