cmake_minimum_required(VERSION 3.16)

project(vscpl1drv-socketcan
        VERSION 26.12.0
        DESCRIPTION "VSCP Level I (CANAL) driver for SocketCAN"
        LANGUAGES C CXX)

if(NOT CMAKE_SYSTEM_NAME STREQUAL "Linux")
    message(FATAL_ERROR "vscpl1drv-socketcan is a Linux driver")
endif()

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Release CACHE STRING "Build type" FORCE)
endif()

# The VSCP daemon looks for Level I drivers in /var/lib/vscp/drivers/level1
if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT)
    set(CMAKE_INSTALL_PREFIX "/var/lib/vscp" CACHE PATH "Install prefix" FORCE)
endif()

# VSCP sources (formerly the vscp git submodule)
include(${CMAKE_CURRENT_SOURCE_DIR}/cmake/dependencies.cmake)
if(NOT EXISTS "${THIRD_PARTY_VSCP_DIR}/src/common/dllist.c")
    message(FATAL_ERROR "VSCP sources not found in ${THIRD_PARTY_VSCP_DIR}")
endif()

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

find_package(Threads REQUIRED)

# A CANAL driver is loaded with dlopen, so it is built as a module without the
# lib prefix: vscpl1drv-socketcan.so
add_library(vscpl1drv-socketcan MODULE
    ${CMAKE_CURRENT_SOURCE_DIR}/linux/vscpl1drv-socketcan.cpp
    ${CMAKE_CURRENT_SOURCE_DIR}/linux/socketcanobj.cpp
    ${THIRD_PARTY_VSCP_DIR}/src/common/dllist.c
)
set_target_properties(vscpl1drv-socketcan PROPERTIES PREFIX "")

target_include_directories(vscpl1drv-socketcan PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}/linux/include
    ${THIRD_PARTY_VSCP_DIR}/src/vscp/common
    ${THIRD_PARTY_VSCP_DIR}/src/common
)

target_compile_definitions(vscpl1drv-socketcan PRIVATE
    __LINUX__
    _REENTRANT
    MAJOR_VERSION=${PROJECT_VERSION_MAJOR}
    MINOR_VERSION=${PROJECT_VERSION_MINOR}
    RELEASE_VERSION=${PROJECT_VERSION_PATCH}
    BUILD_VERSION=0
)

target_link_libraries(vscpl1drv-socketcan PRIVATE Threads::Threads ${CMAKE_DL_LIBS} m)
target_link_options(vscpl1drv-socketcan PRIVATE -Wl,--no-undefined)

install(TARGETS vscpl1drv-socketcan LIBRARY DESTINATION drivers/level1)

# Packages: cpack -G DEB (or TGZ) in the build folder
set(CPACK_PACKAGE_NAME "vscpl1drv-socketcan")
set(CPACK_PACKAGE_VENDOR "Grodans Paradis AB")
set(CPACK_PACKAGE_CONTACT "Ake Hedman <akhe@grodansparadis.com>")
set(CPACK_PACKAGE_DESCRIPTION_SUMMARY "VSCP Level I (CANAL) driver for SocketCAN")
set(CPACK_PACKAGE_HOMEPAGE_URL "https://github.com/grodansparadis/vscpl1drv-socketcan")
set(CPACK_RESOURCE_FILE_LICENSE "${CMAKE_CURRENT_SOURCE_DIR}/LICENSE")
set(CPACK_PACKAGING_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")
set(CPACK_DEBIAN_PACKAGE_SHLIBDEPS ON)
set(CPACK_DEBIAN_FILE_NAME DEB-DEFAULT)
set(CPACK_GENERATOR "DEB;TGZ")
include(CPack)
