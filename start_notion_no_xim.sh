#!/bin/sh

NOTION_XMODIFIERS="$XMODIFIERS" exec env -u XMODIFIERS notion "$@"
