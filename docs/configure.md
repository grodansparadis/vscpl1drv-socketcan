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
| `mask` | Read, but not used by the current driver (see below). Decimal or hex with `0x`. |
| `filter` | Read, but not used by the current driver. |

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

In the current version the mask and filter of the configuration string, and
`CanalSetFilter` / `CanalSetMask`, are accepted but do nothing: all frames
are received. Filter in the host instead (the VSCP daemon and VSCP Works both
can).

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
