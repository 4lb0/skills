# 📄 readme

Crea, audita y reescribe el `README.md` de cualquier repositorio con un estándar
verificable. Inspecciona manifiestos, scripts, CI, variables de entorno y
licencia para no inventar datos, clasifica cada dato como verificado, inferido o
desconocido, y aplica un checklist de 16 reglas con severidades
`BLOCKER`/`WARN`/`INFO`.

## Instalación

Requisitos: Node.js (para `npx`).

```bash
npx skills add https://github.com/4lb0/skills --skill readme
```

## Uso

Se activa cuando pedís crear, mejorar, curar, auditar o reescribir el README de
un proyecto, o cuando mencionás `README`, plantilla de README, `README.tpl` o
documentación del repo.

Puede trabajar en modo auditoría (reporta hallazgos con severidad y veredicto) o
en modo reescritura (entrega el README final, un diff resumido y las preguntas
abiertas que requieren input humano).

Incluye una plantilla base lista para copiar en
[`assets/README.tpl`](assets/README.tpl).

## Ver también

- [`SKILL.md`](SKILL.md) — instrucciones completas del skill.
- [README principal](../README.md)

## Licencia

[CC0 1.0 Universal](../LICENSE).
