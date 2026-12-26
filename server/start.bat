@echo off

rem !!! Replace with your Java 25 installation path \/
for /d %%D in ("C:\Program Files\Eclipse Adoptium\jre-25.*") do set "JAVA=%%~fD\bin\java.exe"

for /d %%V in ("libraries\com\cleanroommc\cleanroom\*-alpha") do set "CLEANROOM=%%~nxV"
rem !!! Replace Xmx/Xms if needed \/
rem !!! Replace the Cleanroom JAR name if needed \|
"%JAVA%" ^
	-Xms6G ^
	-Xmx6G ^
	@user_jvm_args.txt ^
	@libraries\com\cleanroommc\cleanroom\%CLEANROOM%\win_args.txt ^
	nogui %*

pause