NLOCK(5)

# NAME

nlock.toml - configuration file for *nlock*(1)

# DESCRIPTION

_nlock_ uses the TOML configuration format. Details of the TOML file format
are not specified here, though an example configuration is shown which 
demonstrates the general structure of the file. See *EXAMPLE*.

Detailed information on the specifics of options defined in this file should
be found in the *OPTIONS* and *THEMING* sections of *nlock*(1), such
information is omitted here for brevity.

# SECTION: general

	*hideCursor* <bool>
		Whether the mouse cursor should be hidden. Default: true

	*backgroundType* <type>
		Background mode: color, image. Default: color

	*allowEmptyPassword* <bool>
		Whether to validate empty passwords. Default: false

# SECTION: colors

Colors are in either #RRGGBB or #RRGGBBAA format, in any of: uppercase,
lowercase, or mixed case. The '#' prefix is optional.

	*background* <color>
		Background color. Default: #000000FF

	*text* <color>
		Text color. Default: #FFFFFFFF

	*inputBackground* <color>
		Input box background color. Default: #000000FF

	*inputBorder* <color>
		Input box border color. Default: #000000FF

	*frameBorderIdle* <color>
		Idle frame border color. Default: #00000000

	*frameBorderSuccess* <color>
		Success frame border color. Default: #00000000

	*frameBorderFail* <color>
		Fail frame border color. Default: #FF0000FF

# SECTION: font

	*size* <value>
		Font size, in points. Default: 72.0

	*useDpiScaling* <bool>
		Whether to scale fonts based on the DPI of the display. This
		overrides Wayland display scaling. Default: false

	*family* <family>
		Font family. See *nlock*(1) for more information about
		supported fonts.

	*slant* <slant>
		Font slant. See *nlock*(1). Default: normal

	*weight* <weight>
		Font weight. See *nlock*(1). Default: normal

# SECTION: input

	*maskChar* <string>
		Character displayed in place of password characters. Default: \*

	*width* <value>
		Width of the input box, relative to display width. Default: 0.5

	*paddingX* <value>
		Horizontal padding of the input box, relative to display width.
		Default: 0.05

	*paddingY* <value>
		Vertical padding of the input box, relative to display height.
		Default: 0.05

	*radius* <value>
		Radius of input box corners, relative to input box height.
		Default: 0.0

	*border* <value>
		Absolute width of input box border, typically in pixels.

	*visible* <visibility>
		Visibility of the input box: never, content, always. 'content'
		hides the input box when it is empty. Default: always

	*fitToContent* <bool>
		Whether to resize the input box to fit the entered password,
		up to *width*. Default: false

# SECTION: frame

	*border* <value>
		Absolute width of the frame border, typically pixels.
		Default: 25.0

	*radius* <value>
		Absolute radius of the frame border, typically pixels.
		Default: 0.0

# SECTION: image

	*path* <path>
		Absolute path to a background image. See *nlock*(1) for
		supported formats.

	*scale* <mode>
		Image scaling mode: center, fit, fill, stretch, tile.
		Default: fill

# LOCATIONS

_nlock_ will merge configuration files from the following standard locations,
in the following order, if they are found:

- /etc/nlock/nlock.toml
- $XDG_CONFIG_HOME/nlock/nlock.toml
- *OR* $HOME/.config/nlock/nlock.toml

Subsequent merges override options from previous configuration files.

# EXAMPLE

```
[colors]
background = "1E1E2E"
frameBorderFail = "F38BA8"
inputBackground = "1E1E2E"
inputBorder = "CBA6F7"
text = "CDD6F4"

[font]
family = "monospace"
weight = "bold"
useDpiScaling = true

[input]
border = 2.0
visible = "content"
```

# SEE ALSO

- *nlock*(1)
- *https://git.ngill.net/nlock.git*
