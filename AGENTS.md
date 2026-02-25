# AGENTS.md

## Cursor Cloud specific instructions

### Project overview

This is **yfui**, a native iOS Objective-C UI component library/demo app (Xcode project, circa 2014). It demonstrates a custom animated "HamburgerButton" control using UIKit, CoreGraphics, and Core Animation. There are no third-party dependencies, no package manager, and no backend services.

### Platform constraint

This project requires **macOS + Xcode** to build, run, and test. It **cannot** be fully built or run on Linux. The iOS Simulator is macOS-only. There is no `Makefile`, `package.json`, `Podfile`, or any cross-platform build system.

### What works on Linux (Cursor Cloud VM)

Stub headers in `.dev-stubs/` (gitignored, created by the update script) allow basic Objective-C development tooling on Linux:

- **Syntax checking** (all `.m` files):
  ```
  clang -fsyntax-only -ObjC -fobjc-runtime=macosx-10.8 -fobjc-arc \
    -isystem .dev-stubs -Iyfui/yfui -Iyfui/yfui/Control/Button \
    -Wno-objc-property-implementation -Wno-objc-method-access \
    -include yfui/yfui/yfui-Prefix.pch <file.m>
  ```
- **Code formatting lint** (all `.m` and `.h` files):
  ```
  clang-format --dry-run --Werror yfui/yfui/*.m yfui/yfui/*.h \
    yfui/yfui/Control/Button/*.m yfui/yfui/Control/Button/*.h \
    yfui/yfuiTests/*.m
  ```

### Key source files

| File | Purpose |
|---|---|
| `yfui/yfui/Control/Button/HamburgerButton.m` | Core animated hamburger/close button control |
| `yfui/yfui/AppDelegate.m` | App entry point, window/storyboard setup |
| `yfui/yfui/MainViewController.m` | Table view listing demo components |
| `yfui/yfui/TestViewController.m` | Demo screen for HamburgerButton |
| `yfui/yfuiTests/yfuiTests.m` | XCTest placeholder (intentionally fails) |

### Caveats

- `-Wno-objc-property-implementation` is needed because property synthesis differs between GNUstep and Apple runtimes.
- `-Wno-objc-method-access` suppresses warnings about `NSValue` category methods missing from stubs.
- The XCTest test file (`yfuiTests.m`) contains a single `XCTFail` — this is intentional in the original codebase.
- Full build/run/test requires macOS with Xcode 5.1+ (or a modern Xcode with project migration).
