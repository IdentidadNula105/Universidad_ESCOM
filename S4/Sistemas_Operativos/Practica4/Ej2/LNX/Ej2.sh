#!/bin/bash

Dir=$1
nDir=0

if [ $# -ne 1 ]; then
    echo "Numero de argumentos insuficiente."
    exit 1
fi

if [ ! -d "$Dir" ]; then
    echo "Directorio no valido."
    exit 1
fi

cd $Dir

for var in "$Dir"/*.*;
do
    nDir=`expr $nDir + 1`
    echo $var
done

echo "Numero de archivos en $Dir: $nDir"