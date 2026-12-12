# this is the /sbin/c0-daemon file, basically!

import std/[net, os, strutils, osproc]

const socketPath = "/tmp/c1.sock"   # HEY!YOU! YES YOU! VERY IMPORTANT TO MOVE IT TO /RUN AND NOT /TMP THIS IS
                                    # CURRENTLY JUST FOR TESTING ^^^^^^^^

# sanity check and cleanup
if fileExists(socketPath):
    removeFile(socketPath)

# make a socket and wait for a request from c0-*
let server = newSocket(AF_UNIX, SOCK_STREAM, IPPROTO_IP)
server.bindUnix(socketPath)
server.listen()

echo("c0-supervise: started server, listening now")

# this is to keep supervise up and running
while true:
    var client: Socket
    new(client)
    server.accept(client)

    let line = client.recvLine()
    client.close()

    let parts = line.strip().split('\t')
    if parts.len >= 1 and parts[0].len > 0:
        let cmd = parts[0]
        let args = if parts.len > 1: parts[1..^1] else: @[]
        try:
            discard startProcess(
                command = cmd,
                args = args,
                options = {poUsePath, poParentStreams}
            )
        except OSError as error:
            echo "c0-supervise: failed to start [" & cmd & "]. Reason: " & error.msg
