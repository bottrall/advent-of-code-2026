# advent-of-code-2026

Solutions to [Advent of Code 2026](https://adventofcode.com/2026), in Ruby.

## Running a day

Set up a fresh checkout with `bin/setup`. Put your adventofcode.com session cookie in `.env` as `AOC_SESSION=...`, then fetch a day's input and run its solution:

```sh
bin/fetch 6
bin/run 6      # both parts
bin/run 6 1    # part 1 only
```

`bin/fetch` writes the input to `inputs/day06.txt`, which git ignores; you can paste an input there instead.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Released under the [MIT License](LICENSE).
