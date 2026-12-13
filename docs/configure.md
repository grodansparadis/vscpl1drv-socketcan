# Configuration and flags

A host opens a CANAL driver with a **configuration string** and **flags**
(`CanalOpen(const char *pDevice, unsigned long flags)`).

## Configuration string

```
interface[;mask;filter]
```

| Part | Description |
| :--- | :---------- |
| `interface` | The SocketCAN network interface, for example `can0`, `can1` or `vcan0`. |
| `mask` | 32-bit mask, decimal or hex with `0x`. Default 0: all frames are received (see below). |
| `filter` | 32-bit filter, decimal or hex with `0x`. Default 0. |

## Flags

| Bit | Value | Description |
| :-: | :---: | :---------- |
| 31 | `0x80000000` | Debug: the driver writes debug messages to syslog. |

## Set up the interface

The driver does not set the bit rate (`CanalSetBaudrate` returns
`CANAL_ERROR_NOT_SUPPORTED`). Set it and bring the interface up first:

```bash
sudo ip link set can0 type can bitrate 125000
sudo ip link set can0 up
```

A virtual interface for tests:

```bash
sudo modprobe vcan
sudo ip link add dev vcan0 type vcan
sudo ip link set vcan0 up
```

## Filter and mask

A frame is received when `((id XOR filter) AND mask) == 0`, where `id` is the
CAN id with bit 31 set for an extended frame and bit 30 set for a remote
(RTR) frame. A mask bit set to 1 means that bit must match the filter; a
mask of 0 receives everything. The driver filters the frames itself, after
they are read from the socket.

The mask and filter of the configuration string are the starting values.
`CanalSetFilter` and `CanalSetMask` change them while the interface is open.

Example: `can0;0xC00007FF;0x80000123` receives only extended data frames
with id 0x123.

## Use it in the VSCP daemon

```json
"drivers": {
  "level1": [
    {
      "enable": true,
      "name": "socketcan",
      "config": "can0",
      "flags": 0,
      "translation": 0,
      "path": "/var/lib/vscp/drivers/level1/vscpl1drv-socketcan.so",
      "guid": "FF:FF:FF:FF:FF:FF:FF:F5:00:00:00:00:00:00:00:00"
    }
  ]
}
```

## Driver information

`CanalGetDriverInfo` returns an XML description of the configuration string
and flags, which VSCP Works uses for its configuration wizard.
