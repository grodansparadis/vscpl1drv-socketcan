# vscpl1drv-socketcan

A VSCP Level I driver, a *CANAL driver*, for
[SocketCAN](https://docs.kernel.org/networking/can.html), the CAN API of the
Linux kernel. SocketCAN has drivers for most CAN adapters and chips, so with
this driver the VSCP daemon, VSCP Works and other
[CANAL](https://grodansparadis.github.io/vscp-doc-canal) hosts can use any CAN interface Linux knows (`can0`,
`vcan0`, ...).

* Linux only. The driver is `vscpl1drv-socketcan.so`.
* Classic CAN frames, standard and extended ids. As CAN carries Level I
  events, only VSCP classes below 1024 can be sent.
* The bit rate is set on the interface with `ip link`, not by the driver.

On Linux, the newer [vscpl1drv-virtualcan](https://github.com/grodansparadis/vscpl1drv-virtualcan) and the
Level II driver [vscpl2drv-socketcan](https://github.com/grodansparadis/vscpl2drv-socketcan) are
alternatives. VSCP Works can also open a SocketCAN interface directly as a raw
CAN connection.

## Files

| File | What it is |
| :--- | :--------- |
| `linux/vscpl1drv-socketcan.cpp` | The exported CANAL functions. |
| `linux/socketcanobj.cpp` | The driver object: opens the interface, reads and writes frames. |
| `man/vscpl1drv-socketcan.1.md` | The man page. |
| `CMakeLists.txt` | The build. |
| `cmake/dependencies.cmake` | The pinned vscp sources, fetched with FetchContent. |


Copyright (C) 2000-2026 Ake Hedman, Grodans Paradis AB. MIT license.
