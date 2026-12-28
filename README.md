# turmur

<img src="docs/turmur.svg" width="748" alt="The word TURMUR in big letters breaks up. Its characters fly off and settle as a starling, then a container ship, a satellite, a whale, and the word again.">

Give turmur some text pictures. Every character flies to its place in the next
one, along the cheapest overall set of paths, like starlings changing shape.
It plays in your terminal and exports to SVG.

## Quick start

You need [Blood](https://github.com/anomalyco/blood) 0.0.25 and Clang 16 or newer.

```sh
curl -fsSLO https://raw.githubusercontent.com/anomalyco/blood/v0.0.25/tools/install/install.sh
sh install.sh --version 0.0.25
export PATH="$HOME/.blood/bin:$PATH"
```

Then build and run:

```sh
git clone https://github.com/thevilledev/turmur
cd turmur
blood pkg fetch
blood build turmur.main -o turmur
./turmur
```

With no arguments it plays the gallery above. Press `space` to pause, `n` for
the next picture and `q` to quit.

## Usage

Play your own files, in order, over and over:

```sh
./turmur pictures/ship.txt pictures/whale.txt
```

Mix in big letters with `--text`. Add `-o` to save an animation instead of
playing it:

```sh
./turmur --text HELLO pictures/whale.txt -o hello.svg
```

<img src="docs/hello.svg" width="560" alt="The word HELLO turns into a whale and back.">

Play once and leave the last picture on screen, which suits a login greeting:

```sh
./turmur --text HELLO --text WORLD --once
```

Any text is a picture, so pipes work too:

```sh
ls -l | ./turmur - pictures/ship.txt
```

| Option | Meaning |
| --- | --- |
| `-t`, `--text TEXT` | Add TEXT in big letters. Repeat it, and mix it with files |
| `--once` | Stop after the last picture instead of starting over |
| `--hold SECONDS` | Rest on each picture (1.5) |
| `--flight SECONDS` | Time for each change (1.7) |
| `--fps N` | Frames per second (30, or 20 in files) |
| `--color WHEN` | `auto`, `always` or `never`. `auto` obeys `NO_COLOR` |
| `-o`, `--output FILE` | Write `FILE.svg`, or `FILE.cast` for asciinema players |
| `--stats` | Print planning times and average trips |

The SVG has no scripts or fonts, so it plays in a GitHub README. When standard
output is not a terminal, turmur prints the last picture as plain text.

## Make your own pictures

A picture is a plain UTF-8 text file. Spaces are empty and everything else flies.

- Margins are ignored. Pictures are centred on each other.
- Pictures can have any size and any number of characters. Going to a bigger
  picture, characters split. Going to a smaller one, the spare ones merge.
- Shapes with solid areas look best. A few hundred characters is a good size.
- Tabs stop every eight columns. Files with colour codes are refused.

The four drawings in [`pictures/`](pictures) are a good place to start.

## How it works

```mermaid
flowchart LR
    A[Text pictures] --> B[Pair characters<br>with new cells]
    B --> C[Work out frames]
    C --> D[Terminal]
    C --> E[.svg or .cast]
```

Pairing is the [assignment problem](https://en.wikipedia.org/wiki/Assignment_problem).
A trip costs its distance squared, so many short trips beat a few long ones.
Landing on a different character costs as much as a three-column detour.
[blood-incantation](https://github.com/thevilledev/blood-incantation)'s
`matching` package finds the pairs with the lowest total cost.

`./turmur --stats` compares that with pairing characters in reading order:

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

## Limits

- The window must be at least as big as the largest picture. If it isn't,
  turmur says what size it needs and continues once you resize.
- Planning grows with the cube of the character count. Two pictures of 1,000
  characters take about 0.35 s. That is the most turmur solves in one go.
- Bigger pictures are halved into matching pieces first, and each piece is
  solved on its own. Paths stay short, but are no longer the cheapest possible.
  Two pictures of 10,000 characters take about 1.1 s.
- A picture can have up to 10,000 characters, 1,000 columns and 1,000 rows.
- Chinese, Japanese and Korean characters and emoji take two columns. A
  terminal that disagrees on a character's width will show it out of line.
- `--text` knows A-Z, 0-9 and `! ? . , : - + / & ' #`.

Times are from one core of a 2.1 GHz Xeon, on Linux.

## Development

```sh
blood check
blood lint
blood test
blood build e2e.main -o e2e-check && ./e2e-check ./turmur
```

The last line plays the built program in a pseudo-terminal and checks quitting,
signals, resizing and colours.

| File in `src/` | What it does |
| --- | --- |
| `picture`, `banner`, `gallery` | Read, draw and store pictures |
| `flock` | Pair characters with cells |
| `flight`, `ink` | Paths and colours |
| `reel`, `play`, `paint` | Playback in the terminal |
| `film`, `svg`, `cast` | Export |

The animations here are made with `./turmur -o docs/turmur.svg` and
`./turmur --text HELLO pictures/whale.txt -o docs/hello.svg`.

## Licence

[Apache License 2.0](LICENSE). [NOTICE](NOTICE) lists the components used. The
pictures and the banner font were made for this project.
