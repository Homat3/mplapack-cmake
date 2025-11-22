cmake_minimum_required(VERSION 3.15)
project(MplaPackDLL LANGUAGES C CXX)

# Use MinGW toolchain if not already specified
if(NOT CMAKE_TOOLCHAIN_FILE)
    set(CMAKE_TOOLCHAIN_FILE "${CMAKE_SOURCE_DIR}/cmake/MinGWToolchain.cmake" CACHE STRING "Toolchain file")
endif()

# Options
option(ENABLE_GMP "Enable GMP version" ON)
option(ENABLE_MPFR "Enable MPFR version" ON)
option(ENABLE_MPC "Enable MPC version" ON)
option(ENABLE_QD "Enable QD version" ON)
option(ENABLE_DD "Enable DD version" ON)
option(ENABLE_DOUBLE "Enable double version" ON)
option(ENABLE__FLOAT64X "Enable _Float64x version" OFF)
option(ENABLE__FLOAT128 "Enable _Float128 version" OFF)

# Output directories
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib)

# External Dependencies
include(cmake/ExternalDependencies.cmake)

# Include directories
include_directories(${CMAKE_SOURCE_DIR}/include)
include_directories(${CMAKE_SOURCE_DIR}/mpfrc++)

# Subdirectories
add_subdirectory(mpfrc++)
add_subdirectory(mpblas)
add_subdirectory(mplapack)

# Retrieve all object targets
get_property(ALL_OBJECTS GLOBAL PROPERTY MPLAPACK_OBJECT_TARGETS)
set(ALL_OBJECT_EXPRESSIONS "")
foreach(tgt ${ALL_OBJECTS})
    list(APPEND ALL_OBJECT_EXPRESSIONS $<TARGET_OBJECTS:${tgt}>)
endforeach()

# Create the single DLL
add_library(MplaPack SHARED ${ALL_OBJECT_EXPRESSIONS})

# Export all symbols
set_target_properties(MplaPack PROPERTIES WINDOWS_EXPORT_ALL_SYMBOLS ON)

# Allow multiple definitions (same source compiled for different variants)
target_link_options(MplaPack PRIVATE -Wl,--allow-multiple-definition)

# Link dependencies
target_link_libraries(MplaPack PRIVATE mpfrc++)

if(ENABLE_GMP)
    target_link_libraries(MplaPack PRIVATE ${GMP_LIBRARIES})
endif()
if(ENABLE_MPFR)
    target_link_libraries(MplaPack PRIVATE ${MPFR_LIBRARIES})
endif()
if(ENABLE_MPC)
    target_link_libraries(MplaPack PRIVATE ${MPC_LIBRARIES})
endif()
if(ENABLE_QD)
    target_link_libraries(MplaPack PRIVATE ${QD_LIBRARIES})
endif()
if(ENABLE_DD)
    target_link_libraries(MplaPack PRIVATE ${QD_LIBRARIES}) # DD uses QD libs usually or similar
endif()
if(ENABLE__FLOAT128)
    target_link_libraries(MplaPack PRIVATE quadmath)
endif()

# Install the DLL/Lib
install(TARGETS MplaPack
    RUNTIME DESTINATION bin
    ARCHIVE DESTINATION lib
    LIBRARY DESTINATION lib
)

# Copy headers to build directory
file(GLOB PUBLIC_HEADERS "${CMAKE_SOURCE_DIR}/include/*.h")
file(GLOB MPFRCPP_HEADERS "${CMAKE_SOURCE_DIR}/mpfrc++/*.h")

add_custom_target(copy_headers ALL
    COMMAND ${CMAKE_COMMAND} -E make_directory ${CMAKE_BINARY_DIR}/include
    COMMAND ${CMAKE_COMMAND} -E copy_if_different ${PUBLIC_HEADERS} ${MPFRCPP_HEADERS} ${CMAKE_BINARY_DIR}/include
    COMMENT "Copying headers to build directory"
)
add_dependencies(MplaPack copy_headers)
