#---
# Moxa serial port 1 config: 115200, N, 1, 8, H
drvAsynIPPortConfigure("MOXA1", "164.54.204.149:4001", 0, 0, 0)
drvAsynIPPortConfigure("MOXA2", "164.54.204.149:4002", 0, 0, 0)
#
asynOctetSetInputEos("MOXA1", -1, "\n")
asynOctetSetOutputEos("MOXA1", -1, "\n")
asynOctetSetInputEos("MOXA2", -1, "\n")
asynOctetSetOutputEos("MOXA2", -1, "\n")

# PI Piezo motor driver setup parameters:
#     (1) maximum number of controllers in system
#     (2) motor task polling rate (min=1Hz, max=60Hz)
PIE816Setup(2, 10)

# PI Piezo E816 driver configuration parameters:
#     (1) controller being configured
#     (2) asyn port name (string)
#     (3) asyn address (GPIB)
PIE816Config(0, "MOXA1", 0)
PIE816Config(1, "MOXA2", 0)
#!var drvPIE816debug 4

dbLoadTemplate("PI_E816.substitutions")
dbLoadTemplate("pi_e816_poll.substitutions")

# For testing
#dbLoadRecords("$(ASYN)/db/asynRecord.db", "P=18ID:Mono:DCMPiezo:,R=asyn1,PORT=MOXA1,ADDR=0,OMAX=80,IMAX=80")

# Loads direct voltage open loop control of the piezo, useful for setting voltage to zero when turning things off or on
dbLoadTemplate("pi_e816_volts.substitutions")
#var streamDebug 1
