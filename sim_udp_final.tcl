# sim_udp_final.tcl -- Simple Wired UDP + CBR Simulation with Trace File

# Create Simulator Instance
set ns [new Simulator]
$ns color 1 Blue

# Open Trace and NAM Files
set tf [open out.tr w]              ;# ✅ Added line to create normal trace file
set nf [open out.nam w]
$ns trace-all $tf
$ns namtrace-all $nf

# Finish Procedure
proc finish {} {
    global ns tf nf
    $ns flush-trace
    close $tf
    close $nf
    exec nam out.nam &
    exit 0
}

# Create Two Nodes
set n0 [$ns node]
set n1 [$ns node]

# Create Duplex Link (1Mb bandwidth, 10ms delay)
$ns duplex-link $n0 $n1 1Mb 10ms DropTail

# Create UDP Agent and Attach to n0
set udp0 [new Agent/UDP]
$udp0 set class_ 1
$ns attach-agent $n0 $udp0

# Create Null Agent (Receiver) and Attach to n1
set null0 [new Agent/Null]
$ns attach-agent $n1 $null0

# Connect the two agents
$ns connect $udp0 $null0

# Create CBR Application over UDP
set cbr0 [new Application/Traffic/CBR]
$cbr0 set packetSize_ 500
$cbr0 set interval_ 0.005
$cbr0 attach-agent $udp0

# Schedule start, stop, and finish
$ns at 0.5 "$cbr0 start"
$ns at 4.5 "$cbr0 stop"
$ns at 5.0 "finish"

# Run the Simulation
$ns run