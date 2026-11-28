NLOCK(1)

# NAME

nlock - customisable, minimalist screen locker for Wayland

# SYNOPSIS

nlock [OPTIONS...] [COMMAND]

# DESCRIPTION

_nlock_ is a screen locker for Wayland compositors supporting the
ext-session-lock-v1 protocol.

_nlock_ uses a fixed layout, but is very customisable. See *THEMING* for details.

Some features of _nlock_ support multiple backends which provide different sets
of features, with the goal of keeping _nlock_ portable across various systems.
See *BACKENDS* for details.

# OPTIONS

Further options are also documented in the *THEMING* section.

	*-l*, *--log-level* <log level>
		Log verbosity: trace, debug, info, warn, error. Default: info

	*-c*, *--config-file* <path>
		Path to a configuration file. Specifiying this option bypasses
		the loading of system configuration files. See *CONFIGURATION*
		for details.

	*-d*, *--debug*
		Enable debug mode, see *DEBUGGING*.

	*-h*, *--help*
		Print help and exit.

	*-V*, *--version*
		Print version and exit.

# COMMANDS

_nlock_ provides some extra functionality via optional commands. When no
command is specified, the screen locker will run.

	*completions* [shell]
		Generate shell completions for _nlock_. _nlock_ will attempt
		to detect the current shell automatically, if this fails, the
		optional *shell* argument specifies a supported shell: bash,
		zsh, fish.

	*help*
		Print help and exit.

# THEMING

_nlock_ is very customisable, and many options are available for changing the
style of the locker. The locker is composed of three components, the "input
box", the "frame", and the background: the input box shows the currently typed
password; the frame shows the current status (idle, failed authentication,
successful authentication). Each of these can be customised individually.

## General

	*--hide-cursor* <bool>
		Whether to hide the mouse cursor when _nlock_ is active.
		Default: true

	*--bg-type*: <type>
		Background type: color, image. Default: color

	*--pwd-allow-empty* <bool>
		Whether to allow a blank password to be validated.
		Default: false

## Colors

Color values can be specified in either #RRGGBB or #RRGGBBAA format, in either
uppercase, lowercase, or mixed case.

	*--bg-color* <color>
		Background color. Default: #000000FF

	*--text-color* <color>
		Text color. Default: #FFFFFFFF

	*--input-bg-color* <color>
		Background color for the input box. Default: #000000FF

	*--input-border-color* <color>
		Border color for the input box. Default: #000000FF

	*--frame-border-idle-color* <color>
		Idle border color for the frame. Default: #00000000

	*--frame-border-success-color* <color>
		Success border color for the frame. Default: #00000000

	*--frame-border-fail-color* <color>
		Fail border color for the frame. Default: #FF0000FF

## Font

	*--font-size* <value>
		Size of the display font, in points. Default: 72

	*--font-family* <family>
		Font family, if left unspecified or invalid, a sensible
		default will be used. See *BACKENDS*.

	*--font-slant* <slant>
		Text slant: normal, italic, oblique. Default: normal

	*--font-weight* <weight>
		Font weight. Supported values depend on the font backend in
		use. See *BACKENDS*. Default: normal

	*--use-dpi-scaling* <bool>
		Whether to scale fonts based on the DPI of the display. This
		overrides Wayland output scaling. Default: false

## Input Box

	*--mask-char* <character>
		Character to display in place of password characters.
		Default: \*
	
	*--input-width* <value>
		Width of the input box, relative to display width. Default: 0.5

	*--input-padding-x* <value>
		Horizontal padding of the input box, relative to display width.
		Default: 0.05

	*--input-padding-y* <value>
		Vertical padding of the input box, relative to display height.
		Default: 0.05

	*--input-radius* <value>
		Radius of the input box border, relative to the height of the
		input box. Default: 0.0

	*--input-border* <value>
		Absolute width of the input box border in pixels, this will be
		scaled, so 1 unit may not actually correspond to a single
		pixel. Default: 0.0

	*--input-visible* <visibility>
		Visibility of the input box: never, content, always. 'content'
		hides the input box when it is empty. Default: always

	*--fit-to-content* <bool>
		Whether to resize the input box to fit the entered password, up
		to the value specified for *--input-width*. Default: false

## Frame

	*--frame-radius* <value>
		Absolute border radius of the frame in pixels, this will be
		scaled, so 1 unit may not actually correspond to a single
		pixel. Default: 0.0

	*--frame-border* <value>
		Absolute width of the frame border in pixels, this will be
		scaled, so 1 unit may not actually correspond to a single
		pixel. Default: 25.0

## Image

	*--image-path* <path>
		Path to a background image. Supported formats depend on the
		image backend in use, PNG is supported regardless of backend.

	*--image-scale* <mode>
		Background image scaling mode: stretch, fill, fit, center,
		tile. Default: fill

# BACKENDS

Some features of _nlock_ support multiple backends that may change how they
behave.

## Authentication

_nlock_ supports both PAM and BSD Authentication are supported backends,
depending on build configuration. BSD Authentication is the default on OpenBSD,
PAM is the default on all other systems. Both Linux-PAM and Open-PAM are
supported.

## Font

The following font rendering backends are available:

- Cairo (default)
	- font family is restricted to those provided by Cairo's toy font API,
	  for example: monospace.
	- supported font weights: normal, bold

- Pango ('pango' build feature)
	- all font families supported by FreeType can be used, including those
	  installed on the local system.
	- supported font weights: thin, ultralight, light, semilight, book,
	  normal, medium, semibold, bold, ultrabold, heavy, ultraheavy. Not all
	  installed system fonts may support all weights.

## Images

_nlock_ uses Cairo for PNG image loading, which is always available. Other
formats use GDK-Pixbuf, which should be enabled with the 'gdk-pixbuf' build
feature.

# CONFIGURATION

Unless overridden by the *--config-file* option, _nlock_ will identify and
merge TOML-formatted system configuration files from the following locations:

- /etc/nlock/nlock.toml
- $XDG_CONFIG_HOME/nlock/nlock.toml
- *OR* $HOME/.config/nlock/nlock.toml

Command-line options always take precedence over those specified in
configuration files.

See *nlock*(5) for further information on configuration files.

# DEBUGGING

When debug mode is enabled with the *-d* or *--debug* options, the following
will be applied:

- Log verbosity will be set to 'debug' automatically.
- Upon receiving the signal *SIGUSR1*, _nlock_ will exit regardless of
authentication state.

# SEE ALSO

- *nlock*(5)
- *https://git.ngill.net/nlock.git*
