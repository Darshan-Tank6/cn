# stopwait.tcl -- Stop-and-Wait Protocol Simulation in NS2

# Create simulator
set ns [new Simulator]

# Open trace and nam files
set tracefile [open stopwait.tr w]
set namfile [open stopwait.nam w]
$ns trace-all $tracefile
$ns namtrace-all $namfile

# Define two nodes
set n0 [$ns node]
set n1 [$ns node]

# Create duplex link (1 Mbps, 10 ms delay)
$ns duplex-link $n0 $n1 1Mb 10ms DropTail

# Define TCP connection (Stop-and-Wait)
set tcp [new Agent/TCP]
$tcp set window_ 1          ;# Window size = 1 (Stop-and-Wait)
$ns attach-agent $n0 $tcp

set sink [new Agent/TCPSink]
$ns attach-agent $n1 $sink

$ns connect $tcp $sink

# Create FTP application over TCP
set ftp [new Application/FTP]
$ftp attach-agent $tcp

# Start and stop FTP
$ns at 0.5 "$ftp start"
$ns at 4.5 "$ftp stop"

# Finish procedure
proc finish {} {
    global ns tracefile namfile
    $ns flush-trace
    close $tracefile
    close $namfile
    exec nam stopwait.nam &
    exit 0
}

$ns at 5.0 "finish"
$ns run