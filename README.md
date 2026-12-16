# Skills de [Albo](https://albo.ar)

Colección de skills para agentes de IA que uso en mi día a día: mentoría,
entrevistas laborales, gestión de proyectos personales, diarios en HTML y
curaduría de READMEs.

[![License: CC0 1.0](https://img.shields.io/badge/license-CC0%201.0-lightgrey.svg)](LICENSE)

![Demo de Loro en OpenCode](docs/demo.gif)

## Instalación

Requisitos: Node.js (para `npx`).

Instalá un skill puntual con `npx skills add`:

```bash
npx skills add https://github.com/4lb0/skills --skill mentor
```

Reemplazá `mentor` por el nombre del skill que quieras instalar. Cada skill
tiene su propio README con la descripción, la instalación y el uso:

| Skill | Descripción | README |
| --- | --- | --- |
| `mentor` | Genera un documento de objetivos para sesiones de mentoría tech a partir del CV y las metas del mentee. | [`mentor/README.md`](mentor/README.md) |
| `entrevista` | Simulador conversacional de entrevistas laborales con scorecard, feedback por ronda e informe final. | [`entrevista/README.md`](entrevista/README.md) |
| `loro` | Project Manager virtual con tono insistente para gestionar proyectos personales. | [`loro/README.md`](loro/README.md) |
| `readme` | Crea, audita y reescribe READMEs con un estándar verificable y un checklist de 16 reglas. | [`readme/README.md`](readme/README.md) |
| `crear-diario` | Convierte una nota periodística en un HTML imprimible con formato de diario. | [`crear-diario/README.md`](crear-diario/README.md) |

## Uso

Los skills se usan con cada harness que soporte skills (OpenCode, Claude Code o
cualquier agente con acceso al repo). Una vez instalado, se invoca el skill con
`@nombre` o `/nombre` según el harness, o directamente pidiendo lo que resuelve.

Cómo se activa cada uno:

| Skill | Activación |
| --- | --- |
| [`mentor`](mentor/README.md) | Pasás tu CV junto con el rol que querés alcanzar, el plazo, lo que te falta y los caminos que consideraste. |
| [`entrevista`](entrevista/README.md) | Pedís practicar una entrevista o mencionás un puesto al que querés aplicar, pasando tu CV y la descripción del puesto. |
| [`loro`](loro/README.md) | Decís **"Hola Loro"** o le hablás directamente al Loro. Se mantiene activo durante toda la conversación. |
| [`readme`](readme/README.md) | Pedís crear, mejorar, auditar o reescribir el README de un repo, o mencionás `README`, `README.tpl` o documentación del repo. |
| [`crear-diario`](crear-diario/README.md) | Pasás una nota periodística y pedís dejarla "como un diario", "para imprimir en A4", "print.html", o una versión resumida "en una sola página". |

## Licencia

[CC0 1.0 Universal](LICENSE).
