#!/bin/bash

if [[ $# -ne 2 ]]; then
  read -rp "UUT/DUT: " ftest
  read -rp "Testbench: " testbench
  verilator --binary --trace "$ftest" "$testbench"
  exit 1
else
  verilator --binary --trace "$1" "$2"
  exit 1
fi

