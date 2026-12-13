# Build and install

The driver is built with GNU autotools on Linux. The VSCP sources come from
the `vscp` git submodule.

```bash
sudo apt install build-essential git
git clone --recurse-submodules https://github.com/grodansparadis/vscpl1drv-socketcan.git
cd vscpl1drv-socketcan
./configure
make
sudo make install
```

`./configure --enable-debug` makes a debug build. The driver is installed in
`/var/lib/vscp/drivers/level1`, where the VSCP daemon looks for Level I
drivers.

`build_debian_package.sh` makes a Debian package. Packages of earlier versions
are in the [release section](https://github.com/grodansparadis/vscpl1drv-socketcan/releases).
