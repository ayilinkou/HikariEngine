include("${VCPKG_ROOT_DIR}/triplets/x64-linux.cmake")

# Ubuntu 26.04 enables AVX by default. KTX 4.4.2's Basis Universal SSE
# kernel rejects AVX even when the build explicitly requests SSE4.1.
if(PORT STREQUAL "ktx")
    string(APPEND VCPKG_C_FLAGS " -mno-avx")
    string(APPEND VCPKG_CXX_FLAGS " -mno-avx")
endif()
