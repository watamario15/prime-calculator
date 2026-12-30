@echo off
chcp 65001 >nul 2>&1

if not defined PREFIX set "PREFIX=arm-mingw32ce-"

echo *** [ARMv5TE] Compiling C++ sources...
"%PREFIX%g++" -Wall -Wextra -O3 -march=armv5te -c *.cpp
echo *** [ARMv5TE] Compiling resource.rc...
"%PREFIX%windres" -c 65001 resource.rc resource.o
echo *** [ARMv5TE] Linking...
"%PREFIX%g++" *.o -static -s -lcommctrl -o prime-wce-armv5te.exe
