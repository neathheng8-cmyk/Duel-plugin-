@echo off
setlocal
where java >nul 2>nul || (echo Install JDK 21 first: https://adoptium.net & pause & exit /b 1)
set MVN_VER=3.9.9
if not exist maven\bin\mvn.cmd (
  echo Downloading Maven...
  powershell -Command "Invoke-WebRequest https://archive.apache.org/dist/maven/maven-3/%MVN_VER%/binaries/apache-maven-%MVN_VER%-bin.zip -OutFile maven.zip"
  powershell -Command "Expand-Archive maven.zip -DestinationPath . -Force"
  ren apache-maven-%MVN_VER% maven
  del maven.zip
)
call maven\bin\mvn.cmd clean package
echo.
echo Done. Your jar: target\PracticeCore.jar
pause
