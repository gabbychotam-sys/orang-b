@echo off
echo Building OrangeBright...
monkeyc -o build\OrangeBright.prg -m manifest.xml -y developer_key.pem -d fenix8_51mm Main.mc
pause
