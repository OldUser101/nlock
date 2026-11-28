#!/bin/sh

mkdir -p man
scdoc < doc/nlock.1.scd > man/nlock.1
scdoc < doc/nlock.5.scd > man/nlock.5
