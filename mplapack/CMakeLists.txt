file(GLOB MPLAPACK_SOURCES "reference/*.cpp")

# Macro to add mplapack library variant
macro(add_mplapack_library name type defines libs deps)
    if(ENABLE_${type})
        add_library(${name} OBJECT ${MPLAPACK_SOURCES})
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

        # Link libraries
        target_link_libraries(${name} PRIVATE ${libs})
        
        # Dependencies
        if(NOT "${deps}" STREQUAL "")
            add_dependencies(${name} ${deps})
        endif()
        
        # Set position independent code
        set_property(TARGET ${name} PROPERTY POSITION_INDEPENDENT_CODE ON)

        # Collect object targets
        set_property(GLOBAL APPEND PROPERTY MPLAPACK_OBJECT_TARGETS ${name})
    endif()
endmacro()

# GMP
add_mplapack_library(mplapack_gmp GMP "___MPLAPACK_BUILD_WITH_GMP___" "mpblas_gmp;${GMP_LIBRARIES}" "")

# MPFR
add_mplapack_library(mplapack_mpfr MPFR "___MPLAPACK_BUILD_WITH_MPFR___" "mpblas_mpfr;${MPFR_LIBRARIES};${GMP_LIBRARIES};${MPC_LIBRARIES};mpfrc++" "qd")

# QD
add_mplapack_library(mplapack_qd QD "___MPLAPACK_BUILD_WITH_QD___" "mpblas_qd;${QD_LIBRARIES}" "qd")

# DD
add_mplapack_library(mplapack_dd DD "___MPLAPACK_BUILD_WITH_DD___" "mpblas_dd;${QD_LIBRARIES}" "qd")

# Double
add_mplapack_library(mplapack_double DOUBLE "___MPLAPACK_BUILD_WITH_DOUBLE___" "mpblas_double" "")

# _Float64x
add_mplapack_library(mplapack__Float64x _FLOAT64X "___MPLAPACK_BUILD_WITH__FLOAT64X___" "mpblas__Float64x" "")

# _Float128
add_mplapack_library(mplapack__Float128 _FLOAT128 "___MPLAPACK_BUILD_WITH__FLOAT128___" "mpblas__Float128;quadmath" "")
