#! /bin/bash

clear

cmake --build ./cmake-build-debug --target ds2test -j 6 || exit

cd "./cmake-build-debug/build/" || exit

pcsx2 -nogui -batch -elf "$(realpath "./ds2test.elf")"