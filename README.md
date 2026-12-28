# turmur

Animate text art in your terminal. Give turmur two drawings and watch the
characters flock from one shape to the next. Save the loop as an SVG for
your README or an asciinema recording.

<img src="docs/turmur.svg" width="748" alt="The word TURMUR in big letters breaks up. Its characters fly off and settle as a starling, then a container ship, a satellite, a whale, and the word again.">

## Run the gallery

Download a [release](https://github.com/thevilledev/turmur/releases) for Linux
(x86-64 or ARM64) or macOS (Apple silicon). [Verify the archive](docs/development.md#verify-a-release),
extract it and run `./turmur`.

To build from source, use [Blood 0.0.25](docs/development.md#install-blood) and Clang 16 or newer.

```sh
git clone https://github.com/thevilledev/turmur
cd turmur
blood pkg fetch
blood build turmur.main -o turmur
./turmur
```

Press `Space` to pause or resume, `n` to skip ahead and `q` to quit.

## Turn HELLO into a whale

```sh
./turmur --text HELLO pictures/whale.txt -o hello.svg
```

<img src="docs/hello.svg" width="560" alt="The word HELLO turns into a whale and back.">

Drop `-o hello.svg` to play it live. Swap the whale for any UTF-8 text file,
or pipe in your own text with `-`.

```sh
ls -l | ./turmur - pictures/ship.txt
```

- [CLI guide](docs/usage.md) covers drawing pictures, timing and asciinema exports.
- [How it works](docs/development.md#how-it-works) shows how turmur keeps flights short.
- [Development](docs/development.md) covers setup, tests and the source layout.

## Licence

[Apache License 2.0](LICENSE). [NOTICE](NOTICE) lists the components used. The
pictures and the banner font were made for this project.
