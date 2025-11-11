set ns [new Simulation]
set class 1 Blue

set tracefile [open test2.tr w]
set namfile [open test2.nam w]

$ns trace-all $tracefile
$ns namtrace-all $namfile

set n0 [$ns node]
set n1 [$ns node]

$ns duplex-link $n0 $n1 1Mb 10ms DropTail

set tcp [new Agent/TCP]
$tcp set window_ 1
$ns attach-agent $n0 $tcp

set sink [new Agent/TCPSink]
$ns attach-agent $n1 $sink

$ns connect $tcp $sink

set ftp [new Application/FTP]
$ftp attach-agent $tcp

$ns at 0.5 "$ftp start"
$ns at 4.5 "$ftp stop"

proc finish{}{
    global ns tracefile namfile
    $ns flush-trace
    close $tracefile
    close $namfile 
    exec nam test1.nam $ exit 0
}

$ns at 5.0 "finish"

$ns run