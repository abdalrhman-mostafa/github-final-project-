#!/bin/bash
# This script calculates simple interest given principal,
# annual rate of interest and time period in years.
# Do not use this in production. Sample purpose only.
# Author: Upkar Lidder (IBM)
# Additional Authors:
# <your GitHub username>
# Input:
# p, principal amount
# t, time period in years
# r, annual rate of interest
# Output:
# simple interest = p*r*t/100

usage() {
  cat <<'EOF'
Usage: simple-interest.sh [--help]

Prompts for three non-negative whole numbers and prints the simple interest:
  p  principal amount
  r  annual rate of interest (percent per year)
  t  time period in years

Formula: simple interest = p * r * t / 100

Options:
  -h, --help  Show this help and exit without prompting.
EOF
}

if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
  usage
  exit 0
fi

# A whole, non-negative number: digits only. Catches missing, non-numeric
# and negative input.
is_whole_number() {
  case "$1" in
    '' | *[!0-9]*) return 1 ;;
    *) return 0 ;;
  esac
}

read_value() {
  label=$1
  echo "Enter the $label:" >&2
  read -r value
  if ! is_whole_number "$value"; then
    echo "Error: $label must be a non-negative whole number, got '$value'." >&2
    exit 1
  fi
  echo "$value"
}

p=$(read_value principal) || exit 1
r=$(read_value "rate of interest per year") || exit 1
t=$(read_value "time period in years") || exit 1

s=$(( p * r * t / 100 ))
echo "The simple interest is: "
echo "$s"
