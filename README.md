# reika-config

Part of [Reika DE](https://github.com/ReikaDE), a Wayland desktop environment.

The layered TOML settings that Reika's Rust components share. A component's
built-in defaults come first, then `/usr/share/reika/<component>/`, then the
user's file in `~/.config/reika/<component>/` (or `REIKA_CONFIG_DIR`). The
crate reports unknown keys and wrong types without failing, watches the files
for changes, and writes them atomically. The compositor and the session use
it; the .NET components read the same files through `Reika.Config`.

## Building

Requires [`just`](https://github.com/casey/just).

```sh
just build
just test
```

See `CONTRIBUTING.md` for the rules every Reika repository follows.

## License

`MIT`, see `LICENSES/`.
