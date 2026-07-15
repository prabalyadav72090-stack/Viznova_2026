@rem Gradle startup script for Windows — FIXED
@if "%DEBUG%"=="" @echo off
setlocal

set DIRNAME=%~dp0
if "%DIRNAME%"=="" set DIRNAME=.
set APP_HOME=%DIRNAME%
set CLASSPATH=%APP_HOME%\gradle\wrapper\gradle-wrapper.jar

if defined JAVA_HOME (
    set JAVA_EXE=%JAVA_HOME%in\java.exe
) else (
    set JAVA_EXE=java.exe
)

if not exist "%CLASSPATH%" (
    echo ERROR: gradle-wrapper.jar not found
    exit /b 1
)

"%JAVA_EXE%" -Xmx4096m -Dfile.encoding=UTF-8 -classpath "%CLASSPATH%" org.gradle.wrapper.GradleWrapperMain %*

if "%ERRORLEVEL%"=="0" goto end
exit /b 1
:end
endlocal
