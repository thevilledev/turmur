# Developing turmur

## Verify a release

Every new tag push builds and tests the release archives. GitHub Actions
attests their provenance before publishing the release. For a private
repository this requires GitHub Enterprise Cloud.

With the GitHub CLI signed in, substitute your archive and tag below.

```sh
gh attestation verify turmur-linux-x86_64.tar.gz --repo thevilledev/turmur --source-ref refs/tags/v0.1.0
```

## Install Blood

You need [Blood](https://github.com/anomalyco/blood) 0.0.25 and Clang 16 or newer.

```sh
curl -fsSLO https://raw.githubusercontent.com/anomalyco/blood/v0.0.25/tools/install/install.sh
sh install.sh --version 0.0.25
export PATH="$HOME/.blood/bin:$PATH"
```

Follow the [quickstart](../README.md#run-the-gallery) to build turmur.
Run the commands below from the repository root.

## Run the tests

```sh
blood check
blood lint
blood test
blood build e2e.main -o e2e-check && ./e2e-check ./turmur
```

The last line plays the built program in a pseudo-terminal and checks quitting,
signals, resizing and colours.

## Source layout

| File in `src/` | What it does |
| --- | --- |
| `picture`, `banner`, `gallery` | Read, draw and store pictures |
| `flock` | Pair characters with cells |
| `flight`, `ink` | Paths and colours |
| `reel`, `play`, `paint` | Playback in the terminal |
| `film`, `svg`, `cast` | Export |

Regenerate the [README](../README.md) animations with

```sh
./turmur -o docs/turmur.svg
./turmur --text HELLO pictures/whale.txt -o docs/hello.svg
```

## How it works

![Text pictures become character pairs, then frames for the terminal or an SVG or cast file.](flow.svg)

Pairing is the [assignment problem](https://en.wikipedia.org/wiki/Assignment_problem).
A trip costs its distance squared, so many short trips beat a few long ones.
Landing on a different character costs as much as a three-column detour.
[blood-incantation](https://github.com/thevilledev/blood-incantation)'s
`matching` package finds the pairs with the lowest total cost.
If the pictures have different character counts, extra characters split
off or join a nearby character.

Run `./turmur --stats` to compare trip lengths with pairing in reading order.

| Change | Characters | Planning | Average trip | In reading order |
| --- | --- | --- | --- | --- |
| starling to ship | 463 to 668 | 49 ms | 5.0 columns | 16.0 columns |
| ship to satellite | 668 to 491 | 58 ms | 4.7 columns | 20.3 columns |
| satellite to whale | 491 to 603 | 32 ms | 3.3 columns | 18.1 columns |

Nearby characters leave first and distant ones follow. A character that has to
change does so half way. The next change is planned while a picture rests, so
playback doesn't stop for it.

Terminal handling comes from Blood's `terminal` package. It sends only the
cells that changed, and restores the screen and cursor when turmur ends, also
after Ctrl-C or a signal such as `SIGTERM`.

## Planning time

For two equally sized pictures, doubling the character count takes about
eight times as much work. Two pictures of 1,000 characters take about 0.35 s.

Turmur estimates the work as `smaller² × larger` using
the two character counts. Above one billion, it halves the pictures into
matching pieces, solves each piece separately and keeps the cheaper of
that plan and reading order. This trades optimality for speed. Two pictures
of 10,000 characters take about 1.1 s.

Times are from one core of a 2.1 GHz Xeon, on Linux.
