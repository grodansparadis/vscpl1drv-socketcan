# Changes in vscpl1drv-socketcan

Every change that goes into a release is listed here, newest release first.
Add each change under **Unreleased** when it is made. When a release is
tagged, rename **Unreleased** to the version and date, and start a new
**Unreleased** section above it.

## Unreleased

- Docs: install with apt from the VSCP apt repository, https://apt.vscp.org
- Replaced the external README logo with a locally included, attributed VSCP logo.

## 26.12.0 - 2026-12-13

- The mask and filter of the configuration string, CanalSetFilter and
  CanalSetMask now filter received frames; before they did nothing
- Calendar version (year.month.patch), reported by CanalGetDllVersion
- Built with CMake instead of autotools. The vscp submodule is gone: CMake
  downloads the same vscp commit (d75d4f5c6) with FetchContent, checked
  against its SHA256. `cpack -G DEB` replaces `build_debian_package.sh`.
- Includes `canal-macro.h`, the name the header has had in vscp since 2024
- The vscp submodule (vscp) points to the latest vscp master (d75d4f5c6)
- Updated copyright year (19604e5)
- Version information removed from driver dll (3d9bfe5)
- Changed copyright date Correct version information is now returned (DLL_VERSION) (62d16cd)
- Fixed a proper uninstall (6cc7794)
- Added infor about debug but of flags (c58c399)

## v1.1.1 - 2020-05-13

- Bumped version (27e9fae)
- Synced (2d58e5f)
- Logging (1f78544)
- Added logging (60a6d5e)
- Added debug flag (f802c38)
- Edit (5b35b56)
- Added man build (bf889a4)
- ttt (4268e0b)
