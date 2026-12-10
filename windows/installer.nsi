Unicode True
!include "MUI2.nsh"
!include "LogicLib.nsh"

Name "三维矩阵实验室"
OutFile "/home/hatch/workspace/win-build-matrixlab/MatrixLab3D-Setup-x64.exe"
InstallDir "$PROGRAMFILES64\三维矩阵实验室"
InstallDirRegKey HKLM "Software\三维矩阵实验室" "InstallDir"
RequestExecutionLevel admin
SetCompressor /SOLID lzma
BrandingText "三维矩阵实验室 1.0.0"

VIProductVersion "1.0.0.0"
VIAddVersionKey "ProductName" "三维矩阵实验室"
VIAddVersionKey "FileDescription" "三维矩阵实验室安装程序"
VIAddVersionKey "FileVersion" "1.0.0.0"
VIAddVersionKey "ProductVersion" "1.0.0.0"
VIAddVersionKey "CompanyName" "jma65151-sketch"

!define MUI_ABORTWARNING
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_RUN "$INSTDIR\MatrixLab3D.exe"
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "SimpChinese"

Section "安装" SecMain
  SetOutPath "$INSTDIR"
  File /r "/home/hatch/workspace/win-build-matrixlab/out/app-win32-x64\*.*"

  WriteRegStr HKLM "Software\三维矩阵实验室" "InstallDir" "$INSTDIR"
  WriteUninstaller "$INSTDIR\Uninstall.exe"

  CreateDirectory "$SMPROGRAMS\三维矩阵实验室"
  CreateShortcut "$SMPROGRAMS\三维矩阵实验室\三维矩阵实验室.lnk" "$INSTDIR\MatrixLab3D.exe"
  CreateShortcut "$SMPROGRAMS\三维矩阵实验室\卸载三维矩阵实验室.lnk" "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\三维矩阵实验室.lnk" "$INSTDIR\MatrixLab3D.exe"

  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "DisplayName" "三维矩阵实验室"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "DisplayVersion" "1.0.0"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "Publisher" "jma65151-sketch"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "InstallLocation" "$INSTDIR"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "DisplayIcon" "$INSTDIR\MatrixLab3D.exe"
  WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "NoModify" 1
  WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室" "NoRepair" 1
SectionEnd

Section "Uninstall"
  RMDir /r "$INSTDIR"
  Delete "$SMPROGRAMS\三维矩阵实验室\三维矩阵实验室.lnk"
  Delete "$SMPROGRAMS\三维矩阵实验室\卸载三维矩阵实验室.lnk"
  RMDir "$SMPROGRAMS\三维矩阵实验室"
  Delete "$DESKTOP\三维矩阵实验室.lnk"
  DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\三维矩阵实验室"
  DeleteRegKey HKLM "Software\三维矩阵实验室"
SectionEnd
