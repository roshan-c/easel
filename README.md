# Easel

basically, i don't believe [Paper](https://paper.design) should even exist as a product. it opened its alpha in september 2025, and you couldn't point an agent at it through a local MCP server until march 2026. what do you mean? it's a design tool "for teams shipping with agents"! and even now, the local server needs their desktop app running before an agent can read or write anything.

and why are they charging for an infinite canvas? a glorified infinite canvas! the free plan gives your agents 100 MCP tool calls a week, and after that it's $16 a month per editor if you pay yearly ([prices](https://paper.design/pricing) as of december 2026).

then there's [Sketch](https://github.com/michaelshimeles/sketch), an open take on the same idea. sketch is slop. easel is equally slop, but it's mindful slop, which will then be used to make more slop, but hopefully still mindful slop.

also, it's christmas, which means it's slopmas. it's the time for slop.

## clanker readme

Easel is an infinite canvas that agents use to design app screens. It has no window. An agent connects over MCP, draws screens in HTML, takes screenshots to check its work, and exports the result as PNG, JPG, WebP, SVG, PDF or HTML. It can also hand a design over as JSX.

![Four phone screens for a library app, side by side on a canvas](docs/library-app.png)

Claude Sonnet drew these four screens from a one-paragraph prompt, using only Easel's tools.

Easel is written in [Blood](https://blood-lang.org) and does its own layout and drawing, so it needs no browser. Everything runs on your machine, with no account and no limit on tool calls.

### Install

You need [Blood](https://blood-lang.org) 0.0.23 and Clang.

```sh
./install.sh
```

This builds Easel and puts the program, its fonts and its design guides in `~/.easel`. Then connect your agent. For Claude Code:

```sh
claude mcp add --scope user easel -- ~/.easel/bin/easel mcp
```

For any other agent, add a stdio MCP server that runs `~/.easel/bin/easel mcp`. Use the full path if the agent does not expand `~`.

#### Raspberry Pi

The Blood compiler does not run on a Pi 4, so build on a Mac and install over SSH. You also need [uv](https://docs.astral.sh/uv/), which fetches the Zig linker.

```sh
./install-pi.sh pi    # any SSH host running 64-bit ARM Linux
```

### Use it with an agent

Describe the screens you want:

> Use easel to design four phone screens for a library app: home, search, reservations and account. Export them as a PDF.

The server sends the agent its own instructions, so you do not need to explain the tools. There are 24:

| For | Tools |
| --- | --- |
| Canvases and screens | `create_canvas` `list_canvases` `get_canvas` `create_artboard` |
| Drawing and editing | `write_html` `update_styles` `set_text` `rename_nodes` `move_nodes` `duplicate_nodes` `delete_nodes` `script` |
| Shared styles and components | `set_styles` `define_component` `detach_component` |
| Checking and craft | `screenshot` `get_tree` `find_nodes` `list_fonts` `get_guide` |
| Handing over | `export` `get_html` |
| History | `undo` `redo` |

### Use it from the command line

```sh
~/.easel/bin/easel list                        # your canvases
~/.easel/bin/easel export my-app my-app.pdf    # one page per artboard
~/.easel/bin/easel export my-app home.png n1   # one artboard or layer, by id
~/.easel/bin/easel tools                       # what each tool does
```

The file extension sets the export format. Any tool also runs as a command, with its arguments as JSON. This one writes an image per artboard into a folder:

```sh
~/.easel/bin/easel call export '{"canvas":"my-app","format":"png","scale":2,"path":"/tmp/screens"}'
```

### Shared styles and components

Each canvas has its own CSS variables, classes and components. Agents set variables and classes with `set_styles`, and mark a layer as a component in the HTML they write:

```html
<div class="row" data-component="BookRow">
  <p data-prop="title">Emma</p>
  <p data-prop="author">Jane Austen</p>
</div>
<component name="BookRow" title="Beloved" author="Toni Morrison">
```

- Changing a variable, a class or the original component updates every artboard that uses it.
- A copy can replace the text and images marked with `data-prop`, and can have its own `style` and `class`.
- `detach_component` turns a copy into ordinary layers.
- If you delete an original that still has copies, Easel keeps it off the artboards so that you can still edit it.
- `get_html` can return JSX with a function for each component.

### Scripts

An agent can change a lot at once by writing JavaScript for the `script` tool. The other tools become functions, and each call returns data that the next one can use:

```js
const home = create_artboard({ name: "Books", width: 390, height: "auto" })
const rows = ["Emma", "Beloved", "Dune"].map(title => `<p style="padding:16px;color:#1e3a8a">${title}</p>`)
write_html({ node: home.id, html: rows.join("") })

const blue = find_nodes({ style: "#1e3a8a" })
update_styles({ updates: [{ nodes: blue.map(n => n.id), styles: { color: "#b91c1c" } }] })
```

- A script is saved once and undone in one step. If it throws an error, nothing is saved.
- It works on one canvas and is stopped after five seconds or 64 MB of memory.
- It can use the editing tools, `find_nodes`, `get_tree`, `get_canvas` and `get_html`.
- It has no access to files, the network or other programs, except that images named in its HTML are copied into the canvas as usual.

[PsychoScript](https://github.com/anomalyco/psychoscript) runs the scripts inside Easel, so you do not need Node.

### Design guides

Easel tells agents to read a short guide with `get_guide` before they draw. There are five: `craft` for every design, then `mobile`, `web`, `dashboard` and `editorial`.

To add your own, such as your brand's colours and fonts, put a Markdown file in `~/.easel/guides`. Its name becomes the topic, and its first line is the summary agents see in the list. A file with the same name as a built-in guide replaces it.

Installing Easel again updates only `~/.easel/guides/built-in`, so your own files are kept. Set `EASEL_GUIDES` to a folder to look there first.

### Where your work is saved

Canvases are in `~/Documents/Easel`. Set `EASEL_HOME` to keep them somewhere else. Each canvas is a folder holding a JSON file, its images and the last 200 undo steps. Several agents can edit the same canvas at once.

### Limits

- Stylesheets accept `:root` variables and single `.class` rules only.
- Some HTML and CSS is not supported, including `filter`, `backdrop-filter`, floats and tables. Replies list any CSS that was ignored.
- Images must be local files or data URIs. Easel does not download them.
- Fonts must be TrueType. OpenType CFF fonts do not work, and a variable font only gives its default weight.
- Emoji do not render.
- Text can be selected in PDFs, but becomes outlines in SVG files.
- Blood is pre-alpha, so newer versions may not build Easel. `package.blood` pins the version that does.

### Develop

```sh
blood check
blood test
```

| Files in `src/` | What they do |
| --- | --- |
| `main` `tools` `store` | Command line and MCP server, the tools, saving and undo |
| `script` | The JavaScript tool |
| `markup` `doc` `shared` | HTML parsing, the layer tree, shared styles and components |
| `css` `style` `text` `font` `layout` | CSS values, computed styles, line breaking, fonts, layout |
| `scene` `geom` `svg` | The list of drawing operations that every export format uses |
| `raster` `png` `pdf` `svgout` | Writing images, PDFs and SVGs |

`vendor/psychoscript` is a copy of PsychoScript, under the [MIT License](vendor/psychoscript/LICENSE). [VENDORED.md](vendor/psychoscript/VENDORED.md) says how to update it.

The Inter fonts in `fonts/` are under the [SIL Open Font License](fonts/OFL.txt).
