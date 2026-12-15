# homebrew-jmax

Homebrew tap for [JMax](https://charlot-lang.dev), a math-native language and CLI for science, data, and simulation.

## Install

```sh
brew install openie-dev/jmax/jmax
```

Or tap first, then install:

```sh
brew tap openie-dev/jmax
brew install jmax
```

## Verify

```sh
jmax --version
jmax eval "[[1,2],[3,4]] * [5,6]"
```

## Platforms

JMax 0.1.28 supports macOS 12 or newer on Apple silicon and Intel, and Linux with glibc 2.39 or newer on x86-64 and ARM64. [Windows installers and portable archives](https://github.com/openIE-dev/jmax/releases/tag/v0.1.28) are available separately. To try it in a browser, open [Studio](https://charlot-lang.dev/studio/).
