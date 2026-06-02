#!/bin/bash

USER="usuario"
PASSWORD="204lb3rt020"
DATABASE="actualizacion_docente"
FINAL_OUTPUT=`date +%Y%m%d`_$DATABASE.sql
echo "Generando respaldo en: $FINAL_OUTPUT"

mysqldump --user=$USER --password=$PASSWORD $DATABASE > $FINAL_OUTPUT
if [ -f $FINAL_OUTPUT ]; then
    gzip $FINAL_OUTPUT
else
    echo "Error: No se creó el archivo $FINAL_OUTPUT"
    exit 1
fi
