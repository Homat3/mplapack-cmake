include(ExternalProject)

# Use prebuilt MSYS2 libraries instead of building from source
set(EXT_INSTALL_DIR "D:/Kits/Msys64/mingw64")
set(EXT_INCLUDE_DIR ${EXT_INSTALL_DIR}/include)
set(EXT_LIB_DIR ${EXT_INSTALL_DIR}/lib)

# QD library doesn't have a prebuilt MSYS2 package, so we still need to build it
set(SH_EXE "D:/Kits/Msys64/usr/bin/bash.exe")

if(NOT EXISTS "${SH_EXE}")
    message(WARNING "bash.exe not found at ${SH_EXE}. Configure steps for external projects may fail.")
endif()

# Set MSYS2 paths (all Unix-style for bash)
set(MSYS2_PATH "/mingw64/bin:/usr/bin:/usr/local/bin:/bin")

# QD - still build from source since there's no prebuilt package
ExternalProject_Add(qd
    URL ${CMAKE_SOURCE_DIR}/external/qd/download/qd-2.3.23.tar.gz
    PREFIX ${CMAKE_BINARY_DIR}/external/qd
    INSTALL_DIR ${CMAKE_BINARY_DIR}/external/qd_install
    BUILD_IN_SOURCE 1
    CONFIGURE_COMMAND ${SH_EXE} -c "export PATH='${MSYS2_PATH}:$PATH' && ./configure --prefix=${CMAKE_BINARY_DIR}/external/qd_install --enable-shared --disable-static --disable-dependency-tracking --host=x86_64-w64-mingw32 --enable-fma CC=gcc CXX=g++ LDFLAGS='-static-libgcc -static-libstdc++'"
    BUILD_COMMAND ${SH_EXE} -c "export PATH='${MSYS2_PATH}:$PATH' && mingw32-make MAKE=mingw32-make LDFLAGS='-no-undefined -static-libgcc -static-libstdc++'"
    INSTALL_COMMAND ${SH_EXE} -c "export PATH='${MSYS2_PATH}:$PATH' && mingw32-make install MAKE=mingw32-make LDFLAGS='-no-undefined -static-libgcc -static-libstdc++'"
)

# Define variables for use in main project
# GMP, MPFR, MPC are from MSYS2 prebuilt
set(GMP_INCLUDE_DIR ${EXT_INCLUDE_DIR})
set(GMP_LIBRARIES ${EXT_LIB_DIR}/libgmp.dll.a ${EXT_LIB_DIR}/libgmpxx.dll.a)

set(MPFR_INCLUDE_DIR ${EXT_INCLUDE_DIR})
set(MPFR_LIBRARIES ${EXT_LIB_DIR}/libmpfr.dll.a)

set(MPC_INCLUDE_DIR ${EXT_INCLUDE_DIR})
set(MPC_LIBRARIES ${EXT_LIB_DIR}/libmpc.dll.a)

# QD is built from source
set(QD_INCLUDE_DIR ${CMAKE_BINARY_DIR}/external/qd_install/include)
set(QD_LIBRARIES ${CMAKE_BINARY_DIR}/external/qd_install/lib/libqd.dll.a)
