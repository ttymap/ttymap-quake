# ttymap-quake

Earthquakes for [ttymap](https://github.com/Kohei-Wada/ttymap): those of
magnitude 2.5 and more in the past 24 hours, from the
[USGS feed](https://earthquake.usgs.gov/earthquakes/feed/v1.0/geojson.php).

Open the palette with `:` and run:

- **Toggle quakes**: marks each quake on the map, ✸ from magnitude 5, ·
  below, and jumps to the strongest. The feed is read again every five
  minutes. Run it again to stop.
- **Show quake panel**: a window listing them, strongest first, with
  where and how long ago. `C-n` / `C-p` select, Enter flies there.

![The day's quakes around the Philippines and Indonesia, with the panel](assets/quake.png)

They have no keys of their own. To run one with a key, bind it to its id,
`quake` or `quake_panel`, in your `init.lua`:

```lua
ttymap.keymap.set("quake", "e")
ttymap.keymap.set("quake_panel", "E")
```

It has no options.

## Install

ttymap fetches this plugin by default, at the tag it names, so there is
nothing to do; ttymap 0.17.0 and earlier bring their own copy. It needs
ttymap 0.10.0 or later (`ttymap-version`).

To turn it off, declare it disabled in your `init.lua`:

```lua
require("ttymap.pack").setup({
    { "ttymap/ttymap-quake", enabled = false },
})
```

## Tests

`ttymap test` (ttymap v0.16.0 or later) runs `test/quake_spec.lua` against a made-up feed.

## License

Dual-licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or <http://www.apache.org/licenses/LICENSE-2.0>)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or <https://opensource.org/licenses/MIT>)

at your option.
