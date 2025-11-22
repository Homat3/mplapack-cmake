add_library(mpfrc++ INTERFACE)

target_include_directories(mpfrc++ INTERFACE
    ${CMAKE_CURRENT_SOURCE_DIR}
)

# It seems mpfrc++ depends on GMP and MPFR headers
target_include_directories(mpfrc++ INTERFACE
    ${GMP_INCLUDE_DIR}
    ${MPFR_INCLUDE_DIR}
)
