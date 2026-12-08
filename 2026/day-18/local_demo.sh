#!/bin/bash

# Function using local variable
local_example() {
    local NAME="Sudiksha"
    echo "Inside local function: $NAME"
}

# Function using regular variable
global_example() {
    NAME="DevOps Engineer"
    echo "Inside global function: $NAME"
}

echo "===== Local Variable Demo ====="

local_example

echo "Outside local function: ${NAME:-Not Defined}"

echo ""

echo "===== Global Variable Demo ====="

global_example

echo "Outside global function: $NAME"
