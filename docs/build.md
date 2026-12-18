# Build and install

## Install with apt

Released packages (`vscpl1drv-socketcan`) are served by the signed VSCP apt repository
[apt.vscp.org](https://apt.vscp.org), for Debian and Raspberry Pi OS (bullseye, bookworm and trixie) and Ubuntu (jammy and noble).
Add the repository once:

```bash
curl -fsSL https://apt.vscp.org/vscp-archive-keyring.gpg \
  | sudo tee /usr/share/keyrings/vscp-archive-keyring.gpg >/dev/null
. /etc/os-release
echo "deb [signed-by=/usr/share/keyrings/vscp-archive-keyring.gpg] https://apt.vscp.org/ $VERSION_CODENAME main" \
  | sudo tee /etc/apt/sources.list.d/vscp.list
sudo apt update
```

then install with

```bash
sudo apt install vscpl1drv-socketcan
```

and `sudo apt upgrade` brings new releases. Not every release is built for
every distribution and architecture: if apt does not find the package or the
newest version, take it from the
[releases page](https://github.com/grodansparadis/vscpl1drv-socketcan/releases). See the
[VSCP apt repository](https://github.com/grodansparadis/vscp/wiki/VSCP-apt-repository) wiki page for more.

## Quick start

In a checkout of the repository, build it with:

```bash
cmake -S . -B build && cmake --build build
```

The driver is then `build/vscpl1drv-socketcan.so`. The steps below give the
details.

## Step by step

The driver is built with CMake on Linux. The VSCP sources it needs are
downloaded when the build is configured: a pinned vscp commit, checked
against its SHA256 (see `cmake/dependencies.cmake`).

```bash
sudo apt install build-essential cmake git
git clone https://github.com/grodansparadis/vscpl1drv-socketcan.git
cd vscpl1drv-socketcan
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build
sudo cmake --install build
```

`-DCMAKE_BUILD_TYPE=Debug` makes a debug build. The driver is installed in
`/var/lib/vscp/drivers/level1`, where the VSCP daemon looks for Level I
drivers.

`cpack -G DEB` in the `build` folder makes a Debian package. Packages of
earlier versions are in the [release section](https://github.com/grodansparadis/vscpl1drv-socketcan/releases).

## Use a local vscp checkout

To build against your own vscp sources instead of the download:

```bash
cmake -S . -B build -DFETCHCONTENT_SOURCE_DIR_TP_VSCP=/path/to/vscp
```
