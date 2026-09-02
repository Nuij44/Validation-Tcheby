# CMake generated Testfile for 
# Source directory: /users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar
# Build directory: /users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/fortran/testpar
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
add_test(MPI_TEST_FORT_parallel_test "/usr/bin/srun" "-n" "128" "/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/bin/parallel_test")
set_tests_properties(MPI_TEST_FORT_parallel_test PROPERTIES  _BACKTRACE_TRIPLES "/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeTests.cmake;18;add_test;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeTests.cmake;0;;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeLists.txt;143;include;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeLists.txt;0;")
add_test(MPI_TEST_FORT_subfiling_test "/usr/bin/srun" "-n" "128" "/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/bin/subfiling_test")
set_tests_properties(MPI_TEST_FORT_subfiling_test PROPERTIES  _BACKTRACE_TRIPLES "/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeTests.cmake;23;add_test;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeTests.cmake;0;;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeLists.txt;143;include;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeLists.txt;0;")
add_test(MPI_TEST_FORT_async_test "/usr/bin/srun" "-n" "128" "/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/build/bin/async_test")
set_tests_properties(MPI_TEST_FORT_async_test PROPERTIES  _BACKTRACE_TRIPLES "/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeTests.cmake;28;add_test;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeTests.cmake;0;;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeLists.txt;143;include;/users/mariotcl/Validation-Tcheby/ThirdParty/hdf5-1.14.5-cray/fortran/testpar/CMakeLists.txt;0;")
