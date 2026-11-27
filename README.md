# Oh My Tcsh

## A minimal, self-contained framework for Tcsh

## Introduction

TENEX C Shell ( `tcsh` ) is used across Various UNIX / Linux systems.
Although it is no longer widely used on modern platforms,
it continues to be an important choice on many legacy systems.

Oh My Tcsh ( OMT ) is a native Tcsh shell framework and
**improves the experience of the legacy systems**.

With batteries included, OMT helps the legacy Tcsh users **improve their
interactive shell experience**, using the minimum amount of resources.
It is not an attempt to make `tcsh` another Zsh or Fish,
but rather to empower the classic shell it already is.

## Dependencies

- Generic BSD / Darwin / Linux
- Tcsh

```
# Developed & tested on
FreeBSD 15.1-RELEASE-p1 GENERIC amd64
tcsh 6.22.04 (Astron) 2021-04-26 (x86_64-amd-FreeBSD) options wide,nls,dl,al,kan,sm,rh,color,filec

# Tested on
Fedora Linux 44, amd64
```

## Global Installation (Managed)

### FreeBSD Package

- Download from [Releases](https://codeberg.org/gzh/ohMyTcsh/releases)

- Install with `pkg`

- Copy `<prefix>/ohmytcsh/.sample.globInst.tcshrc` to `~/.tcshrc`

See also: message output during pkg installation

> `<prefix>` is usually `/usr/local/share` by default

## User Installation (Manual)

- Download a [Release](https://codeberg.org/gzh/ohMyTcsh/releases)

Unzip into `~/.omt/`

- Or get a development snapshot with `git`

```shell
git clone https://codeberg.org/gzh/ohMyTcsh.git ~/.omt/
```

- Edit `.tcshrc`

```shell
# Sample .tcshrc for user installation
# i.e. installed with git clone
#
# omtPrefix set to ~/.omt

set omtPrefix  = "~/.omt"  # Change as required.


# Set the plugins and theme as required.
set omtPlugins = ( aliases gitAliases gitStatus lsColor omtInfo prompt safeFileOperations title )
set omtTheme   = "default"

source $omtPrefix/ohMyTcsh.tcsh
```

Or copy `sample.userInst.tcshrc` to `~/.tcshrc` as required.

## Available Plugins

| Plugin               | Description                       |
| -------------------- | --------------------------------- |
| `aliases`            | Shortcuts for daily operations    |
| `gitAliases`         | Shortcuts for common git commands |
| `gitStatus`          | Git status display in the prompt  |
| `lsColor`            | Coloured output for `ls` & `tree` |
| `omtInfo`            | OMT Information                   |
| `prompt`             | Prompt Display                    |
| `safeFileOperations` | `rm` `mv` `cp` safer aliases      |
| `title`              | Console title auto restoration    |

## Console Title

The `title` plugin keeps the console title in sync with the shell.

Some programs (`vim`, `ssh`, `tmux`, ...) change the console title and do
not restore it when they exit. The plugin embeds the title in `$prompt`,
so OMT puts its own title back in front of every prompt, and the title is
restored as soon as such a program quits.

> The plugin works by prepending the escape sequence to `$prompt`, so it
> must be listed **after** `prompt` in `omtPlugins`. For the same reason,
> a custom `$prompt` has to be set before OMT is sourced.

The default format is `[%~] %n@%m`, e.g. `[~/src/ohMyTcsh] gzhang@host`.
Set `_omtTitleFormat` before sourcing OMT to change it:

```shell
# Directory only: ~/src/ohMyTcsh
set _omtTitleFormat = "%~"

# Directory, then user and host: ~/src/ohMyTcsh - gzhang@host
set _omtTitleFormat = "%~ - %n@%m"
```

The format is expanded by Tcsh exactly like a prompt, so the usual prompt
escapes work, e.g. `%n` (user), `%m` (short host), `%M` (full host),
`%~` (directory), `%c` (directory basename) and `%%` (a literal `%`).

## Note on Tcsh Scripting

Tcsh is one of the many "legacy" shells for UNIX systems.

However, it is not an ideal language for shell scripting.

For information about Tcsh / Csh shell programming,
please read [Csh Programming Considered Harmful](http://www.faqs.org/faqs/unix-faq/shell/csh-whynot/)

Despite Tcsh is not a good shell programming language,
the interactive Tcsh Shell is still used in a few scenarios.

OMT is designed to enhance the **interactive shell experience**,
not to encourage complex scripting in Tcsh.

Refer to [Tcsh FAQ](https://www.tcsh.org/faq/) for more information.

## Copyright Information

Copyright (c) 2026 Gordon Zhang.

Licensed under the 3-Clause BSD License.
