#!/bin/bash
cat $1 | ./normalize.sh | ./tojson.sh

