#!/bin/bash

# Setup sherlock
if [ ! -d "backends/sherlock" ]; then
    git clone https://github.com/diogocabral/sherlock.git backends/sherlock
fi

if [ ! -d "helpers" ]; then
    mkdir helpers
fi

if [ ! -f "helpers/sherlock" ]; then
    cd backends/sherlock
    make
    cp sherlock ../../helpers/sherlock
    cd ../..
fi


# Setup dolos
if ! npm list -g @dodona/dolos > /dev/null 2>&1; then
    npm install -g @dodona/dolos
fi


# Get the first argument
first_arg=$1

# Get the second argument
second_arg=$2


python3 main.py -e $first_arg -f $second_arg