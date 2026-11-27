#!/usr/bin/env tcsh

# SPDX-License-Identifier: BSD-3-Clause

#  =======================================================
#  OMT Plugin title: Restore console titles automatically
#  Copyright 2026 Gordon Zhang
#  =======================================================


if ( $?prompt ) then
  # Format: %n user, %m short host, %M full host, %~ current dir,
  # %c dir basename, %t time
  if ( ! $?_omtTitleFormat ) set _omtTitleFormat = "[%~] %n@%m"

  # OSC 0 sets the icon name and the window title. The sequence lives in
  # $prompt, so tcsh emits it again before every prompt: a title changed
  # by vim, ssh, tmux, ... is restored as soon as they exit. Load this
  # plugin after the prompt plugin.
  set prompt = "%{\033]0;${_omtTitleFormat}\007%}$prompt"
endif

