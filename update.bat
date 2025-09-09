@echo off

set "cmake_path=C:\Users\Docker\c3c"

rem Copy the directory from Z: to the local path
xcopy Z:\c3c C:\Users\Docker\c3c /E /I

rem Change to the target directory
cd "C:\Users\Docker\c3c"
if errorlevel 1 (
    echo Failed to change directory to C:\Users\Docker\c3c.
    exit /b
)

rem Delete the CMakeCache.txt files if they exist
del "C:\Users\Docker\c3c\build\CMakeCache.txt" /Q
if errorlevel 1 (
    echo Failed to delete build\CMakeCache.txt or it does not exist.
) else (
    echo Deleted build\CMakeCache.txt successfully.
)

del "C:\Users\Docker\c3c\build\_deps\llvm_windows-subbuild\CMakeCache.txt" /Q
if errorlevel 1 (
    echo Failed to delete build\_deps\llvm_windows-subbuild\CMakeCache.txt or it does not exist.
) else (
    echo Deleted build\_deps\llvm_windows-subbuild\CMakeCache.txt successfully.
)

pushd "%cmake_path%"
if errorlevel 1 (
    echo Failed to change directory to %cmake_path%.
    exit /b
)
cmake --preset windows-vs-2022-release
cmake --build --preset windows-vs-2022-release

pause
