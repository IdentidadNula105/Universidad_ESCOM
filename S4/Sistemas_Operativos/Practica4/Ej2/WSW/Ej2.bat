@echo off

set ArgCount=0
for %%i in (%*) do (
    set /a ArgCount+=1
)

if %ArgCount% NEQ 1 (
    echo Numero de argumentos insuficiente.
) else (
    set dir=%1
    set nDir=0
    
    if exist %dir% (
        FOR %%V IN ("%dir%\*") do (
            echo %%V
            set /a nDir+=1
            )
        echo Numero de archivos en %dir%: %nDir%
    ) else (
        echo Directorio no valido.
    )
)