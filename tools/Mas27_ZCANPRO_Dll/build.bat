@echo off
REM Build Win32 Release DLL for ZCANPRO (run in "x86 Native Tools Command Prompt for VS")
REM   cl /LD /O2 /EHsc /DKEYGENALGO_EXPORTS GenerateKeyExImpl.cpp /Fe:Mas27_GenerateKeyEx.dll /link bcrypt.lib /DEF:GenerateKeyEx.def

echo Open Visual Studio, create:
echo   Win32 DLL project (Release ^| x86)
echo   Add: GenerateKeyExImpl.cpp, KeyGenAlgoInterfaceEx.h, GenerateKeyEx.def
echo   Link: bcrypt.lib
echo   Output: Mas27_GenerateKeyEx.dll
