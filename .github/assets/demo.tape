# VHS tape for cliff.hx — https://github.com/charmbracelet/vhs
# Run with: vhs demo.tape
#
# Navigates ~/Dev/ghostty (a Zig codebase) read only, no edits or saves.
# Shows cliff folding on config/key.zig's Value function: fold the nested if
# block, then the for loop around it, then the whole function, then unfold to
# prove the inner folds are preserved.

Require hx

Output "/home/raffaele/Dev/cliff/.github/assets/preview.gif"

Set Shell "bash"
Set Theme "VibrantInk"
Set FontFamily "JetBrainsMono Nerd Font Mono"
Set FontSize 18
Set Width 1600
Set Height 1000
Set Padding 20
Set TypingSpeed 60ms
Set WindowBar Colorful

Hide
Type "cd ~/Dev/ghostty && hx src/config/key.zig"
Enter
Sleep 2s
Type ":theme catppuccin_mocha_transparent"
Enter
Sleep 1s
Show

Sleep 700ms

# Center the Value function on screen
Type ":38"
Enter
Type "gs"
Sleep 1.6s

# Cursor on the if header, fold its block
Type ":cliff-fold"
Enter
Sleep 1.6s

# Cursor on the for header, fold the loop around it
Type ":37"
Enter
Type "gs"
Sleep 900ms
Type ":cliff-fold"
Enter
Sleep 1.6s

# Cursor on the function signature, fold the whole function to one line
Type ":32"
Enter
Type "gsw"
Sleep 900ms
Type ":cliff-fold"
Enter
Sleep 2s

# Unfold just the function, the for and if inside stay folded
Type ":cliff-unfold"
Enter
Sleep 2s

# Unfold the for too, the if block inside is still folded
Type ":37"
Enter
Type "gs"
Sleep 800ms
Type ":cliff-unfold"
Enter
Sleep 2s

# Clear whatever is left
Type ":cliff-unfold-all"
Enter
Sleep 1.4s

Hide
Type ":qa!"
Enter
Sleep 500ms
