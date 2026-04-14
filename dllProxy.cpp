#include <Windows.h>
#include <iostream>

BOOL WINAPI DllMain(HINSTANCE hinstDLL, DWORD fdwReason, LPVOID lpvReserved ) 
{
    if (fdwReason == DLL_PROCESS_ATTACH) {
        std::cout << "injetado" << std::endl;
    }

    return TRUE;
}
