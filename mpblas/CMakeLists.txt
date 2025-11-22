file(GLOB MPBLAS_SOURCES "reference/*.cpp")

# Macro to add mpblas library variant
macro(add_mpblas_library name type defines libs deps)
    if(ENABLE_${type})
        add_library(${name} OBJECT ${MPBLAS_SOURCES})
        target_compile_definitions(${name} PRIVATE ${defines})
        
        # Add include directories
        target_include_directories(${name} PRIVATE 
    ${CMAKE_SOURCE_DIR}/include
    ${CMAKE_CURRENT_SOURCE_DIR}/reference
    ${GMP_INCLUDE_DIR}
    ${QD_INCLUDE_DIR}
)
        target_include_directories(${name} INTERFACE
            ${CMAKE_SOURCE_DIR}/include
        )

        # Link libraries (for usage requirements)
        target_link_libraries(${name} PRIVATE ${libs})
        
        # Dependencies
        if(NOT "${deps}" STREQUAL "")
            add_dependencies(${name} ${deps})
        endif()

        # Set position independent code for shared library linking
        set_property(TARGET ${name} PROPERTY POSITION_INDEPENDENT_CODE ON)

        # Collect object targets
        set_property(GLOBAL APPEND PROPERTY MPLAPACK_OBJECT_TARGETS ${name})
    endif()
endmacro()

# GMP
add_mpblas_library(mpblas_gmp GMP "___MPLAPACK_BUILD_WITH_GMP___" "${GMP_LIBRARIES}" "")

# MPFR
add_mpblas_library(mpblas_mpfr MPFR "___MPLAPACK_BUILD_WITH_MPFR___" "${MPFR_LIBRARIES};${GMP_LIBRARIES};${MPC_LIBRARIES};mpfrc++" "qd")

# MPC (Included in MPFR if enabled)
# add_mpblas_library(mpblas_mpc MPC "___MPLAPACK_BUILD_WITH_MPC___" "${MPC_LIBRARIES};${MPFR_LIBRARIES};${GMP_LIBRARIES};mpfrc++" "mpc")

# QD
add_mpblas_library(mpblas_qd QD "___MPLAPACK_BUILD_WITH_QD___" "${QD_LIBRARIES}" "qd")

# DD
add_mpblas_library(mpblas_dd DD "___MPLAPACK_BUILD_WITH_DD___" "${QD_LIBRARIES}" "qd")

# Double
add_mpblas_library(mpblas_double DOUBLE "___MPLAPACK_BUILD_WITH_DOUBLE___" "" "")

# _Float64x
add_mpblas_library(mpblas__Float64x _FLOAT64X "___MPLAPACK_BUILD_WITH__FLOAT64X___" "" "")

# _Float128
add_mpblas_library(mpblas__Float128 _FLOAT128 "___MPLAPACK_BUILD_WITH__FLOAT128___" "quadmath" "")
