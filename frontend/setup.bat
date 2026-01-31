@echo off
echo SporApp Setup Basladilir...
echo.

WHERE flutter >nul 2>nul
IF %ERRORLEVEL% NEQ 0 (
    echo [XATA] 'flutter' emri tapilmadi!
    echo Zehmet olmasa Flutter SDK-ni yukleyin ve PATH-e elave edin.
    pause
    exit /b
)

echo [1/3] Flutter layihesini konfiqurasiya edir...
call flutter create .

echo.
echo [2/3] Paketleri yukleyir...
call flutter pub get

echo.
echo [3/3] Hazirdir! Tətbiqi işə salmaq üçün 'flutter run' yazın.
echo.
pause
