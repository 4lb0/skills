# 📰 crear-diario

Convierte una nota o artículo periodístico en un HTML imprimible con formato de
diario (masthead, volanta, titular, copete, firma, columnas, letra capital y
citas destacadas), listo para imprimir o guardar como PDF en A4.

## Instalación

Requisitos: Node.js (para `npx`).

```bash
npx skills add https://github.com/4lb0/skills --skill crear-diario
```

## Uso

Se activa cuando pasás una nota o texto periodístico y pedís dejarlo "como un
diario", "como si fuera un diario", "para imprimir", "imprimible", "print.html",
"maquetar una nota", "que se vea como periódico" o "para imprimir en A4"; cuando
mencionás "diario", "periódico" o "nota" junto con "imprimir"; cuando aportás el
texto con los marcadores `<Titulo>` / `<Cuerpo>`; o cuando pedís una "versión
resumida", "en una sola página" o "que entre en una hoja".

Genera en el directorio de trabajo actual:

| Pedido | Archivo | Contenido |
| --- | --- | --- |
| Por defecto | `print.html` | Multipágina: reparte la nota completa en hojas A4. |
| "en una sola página", "que entre en una hoja", "versión resumida" | `print_v2.html` | Una única hoja A4 con la nota resumida. |

## Ver también

- [`SKILL.md`](SKILL.md) — instrucciones completas del skill.
- [README principal](../README.md)

## Licencia

[CC0 1.0 Universal](../LICENSE).
