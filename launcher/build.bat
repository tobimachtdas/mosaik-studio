@echo off
rem Baut "Mosaik Studio.exe" mit dem C#-Compiler, der in Windows bereits enthalten ist.
cd /d "%~dp0"
set CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe
if not exist "%CSC%" set CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe
"%CSC%" /nologo /target:winexe /optimize+ /win32icon:icon.ico /reference:System.Windows.Forms.dll /resource:"..\app\Mosaik Studio.html",MosaikStudio.html /out:"Mosaik Studio.exe" Launcher.cs
if errorlevel 1 (echo Build fehlgeschlagen & pause & exit /b 1)
echo Fertig: %~dp0Mosaik Studio.exe
