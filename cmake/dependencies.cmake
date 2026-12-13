# dependencies.cmake
#
# The VSCP sources, fetched at configure time with FetchContent. They used to
# come from the vscp git submodule and are pinned to the same commit. The
# download is checked against its SHA256.
#
# To use a local checkout instead, set FETCHCONTENT_SOURCE_DIR_TP_VSCP, for
# example -DFETCHCONTENT_SOURCE_DIR_TP_VSCP=/path/to/vscp.
# FETCHCONTENT_FULLY_DISCONNECTED=ON reuses downloaded sources offline.
#
# To move to another vscp commit, change the commit in the URL and the hash
# (sha256sum of the downloaded tarball).
#
# Sets:
#   THIRD_PARTY_VSCP_DIR               grodansparadis/vscp
#

include_guard(GLOBAL)
include(FetchContent)

set(_tp_options)
if(NOT CMAKE_VERSION VERSION_LESS "3.18")
    # Populate the sources only; the vscp project is not added to the build.
    list(APPEND _tp_options SOURCE_SUBDIR "__sources_only__")
endif()
if(NOT CMAKE_VERSION VERSION_LESS "3.24")
    list(APPEND _tp_options DOWNLOAD_EXTRACT_TIMESTAMP TRUE)
endif()

# grodansparadis/vscp @ d75d4f5c6c097a1dca841b63727c79c522b701ce
FetchContent_Declare(
    tp_vscp
    URL https://codeload.github.com/grodansparadis/vscp/tar.gz/d75d4f5c6c097a1dca841b63727c79c522b701ce
    URL_HASH SHA256=709763c16c995b65787e72947f9c3f45a03a404c708286c7cad00b53dcaedbb5
    ${_tp_options}
)

if(CMAKE_VERSION VERSION_LESS "3.18")
    FetchContent_GetProperties(tp_vscp)
    if(NOT tp_vscp_POPULATED)
        FetchContent_Populate(tp_vscp)
    endif()
else()
    FetchContent_MakeAvailable(tp_vscp)
endif()

set(THIRD_PARTY_VSCP_DIR "${tp_vscp_SOURCE_DIR}")
