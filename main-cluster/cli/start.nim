import std/os

let cliargs = commandLineParams()

if cliargs.len < 1:
    echo("c1-start: No services given")
    quit 1

if cliargs "--help":
    echo("hi")

for arg in cliargs:
    echo(arg)