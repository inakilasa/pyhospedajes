# Empezar (en el servidor)

```
unzip hospedajes-scaffold.zip && cd hospedajes
git init -b main && mkdir -p docs/_private
./scripts/doctor.sh          # te dice qué falta y el comando exacto
./scripts/next.sh            # arranca la tarea siguiente con su modelo y esfuerzo
```

Cada sesión termina con un bloque de cierre. Sal con `/exit` y vuelve a ejecutar
`./scripts/next.sh`. Si arrancas Claude Code a mano, `/model sonnet`, `/effort medium` y
`/next` hacen lo mismo.

Si `claude "/next"` no ejecutara el comando al arrancar, escribe `/next` tú.

Lee `docs/ACCESOS.md` para lo que tendrás que dar y `docs/ESTRATEGIA.md` para el porqué.
