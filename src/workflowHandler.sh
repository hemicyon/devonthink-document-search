#!/bin/bash

VPREFS="${HOME}/Library/Caches/com.runningwithcrayons.Alfred/Workflow Data/"
NVPREFS="${HOME}/Library/Application Support/Alfred/Workflow Data/"

RESULTS=()

################################################################################
# Adds a result to the result array
#
# $1 uid
# $2 arg
# $3 title
# $4 subtitle
# $5 icon
# $6 valid
# $7 autocomplete
###############################################################################
addResult() {
  RESULT="<item uid='$(xmlEncode "$1")' arg='$(xmlEncode "$2")' valid='$6' autocomplete='$7'><title>$(xmlEncode "$3")</title><subtitle>$(xmlEncode "$4")</subtitle><icon>$(xmlEncode "$5")</icon></item>"
  RESULTS+=("$RESULT")
}

###############################################################################
# Prints the feedback xml to stdout
###############################################################################
getXMLResults() {
  echo "<?xml version='1.0'?><items>"

  for R in "${RESULTS[@]}"; do
    printf '%s\n' "$R"
  done

  echo "</items>"
}

###############################################################################
# Escapes XML special characters with their entities
###############################################################################
xmlEncode() {
  echo "$1" | sed s/"&"/"\&amp;"/ | sed s/">"/"\&gt;"/ | sed s/"<"/"\&lt;"/ | sed s/"\'"/"\&apos;"/ | sed s/"\""/"\&quot;"/
}

###############################################################################
# Read the bundleid from the workflow's info.plist
###############################################################################
getBundleId() {
  /usr/libexec/PlistBuddy  -c "Print :bundleid" "info.plist"
}

###############################################################################
# Get the workflow data dir
###############################################################################
getDataDir() {
  local BUNDLEID=$(getBundleId)
  echo "${NVPREFS}${BUNDLEID}"
}

###############################################################################
# Get the workflow cache dir
###############################################################################
getCacheDir() {
  local BUNDLEID=$(getBundleId)
  echo "${VPREFS}${BUNDLEID}"
}

###############################################################################
# JSON for showResults() owing to xml being deprecated and
# needing more robust functionality and compatability. 
###############################################################################

JSON_RESULTS=()

################################################################################
# Adds a result to the result array
#
# $1 uid (uuid)
# $1 arg (uuid)
# $3 title (filename)
# $4 subtitle (dbname)
###############################################################################

addJSONResult() {
  JSON_RESULTS+=("$1"$'\034'"$3"$'\034'"$4")
}

###############################################################################
# Print JSON
###############################################################################

getJSONResults() {
  {
    for R in "${JSON_RESULTS[@]}"; do
      IFS=$'\034' read -r UUID TITLE DBNAME <<< "$R"
      printf '%s\0%s\0%s\0' "$UUID" "$TITLE" "$DBNAME"
    done
  } | SEARCHTERM="$QUERY" python3 -c '
import json
import os
import sys

fields = sys.stdin.buffer.read().decode().split("\0")
print(repr(fields), file=sys.stderr)
items = []

for i in range(0, len(fields) - 1, 3):
#for i in range(0, len(fields) - 1, 3):
  uuid, title, dbname = fields[i:i+3]

  if not uuid:
    continue

  items.append({
    "uid": uuid,
    "title": title,
    "subtitle": dbname,
    "arg": uuid,
    "mods": {
      "alt": {
        "valid": True,
        "arg": " ",
        "variables": {
          "searchterm": os.environ["SEARCHTERM"],
          "database_name": dbname
        }
      }
    }
  })

print(json.dumps({
  "variables": {
    "searchterm": os.environ["SEARCHTERM"]
  },
  "items": items
}, ensure_ascii=False))
'
}