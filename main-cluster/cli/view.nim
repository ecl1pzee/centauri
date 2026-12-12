import std/os

let cliargs = commandLineParams()

if cliargs.len < 1:
    echo("c1-view: No services given")
    quit 1

for arg in cliargs:
    echo(arg)