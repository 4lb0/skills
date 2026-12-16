# {{Nombre del Proyecto}}

{{Una o dos líneas: qué es, qué problema resuelve y para quién.}}

<!-- Badges: solo si aportan información real. Si no aplica, borrar. -->
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![CI](https://img.shields.io/badge/CI-passing-brightgreen.svg)](.github/workflows/ci.yml)

<!-- Demo: captura, GIF o link a demo en vivo. Si no existe, borrar. -->
![Demo](./docs/demo.gif)

<!-- Tabla de contenidos: solo si el README supera ~150 líneas. -->
## Tabla de contenidos

- [Descripción](#descripción)
- [Features](#features)
- [Requisitos previos](#requisitos-previos)
- [Instalación](#instalación)
- [Uso rápido](#uso-rápido)
- [Configuración](#configuración)
- [Contribuir](#contribuir)
- [Licencia](#licencia)

## Descripción

{{2–4 oraciones: qué problema existe, cómo lo resuelve el proyecto y por qué es distinto de las alternativas. Sin marketing ni relleno.}}

## Features

<!-- Solo si el proyecto tiene varias capacidades. Si es una sola cosa, borrar. -->
- {{Funcionalidad principal}}
- {{Otra funcionalidad concreta}}
- {{Límite o característica diferencial}}

## Requisitos previos

- {{Runtime o herramienta}} {{versión mínima exacta}}, ej. Node.js 20+, Python 3.10+
- {{Dependencia externa, si aplica}}, ej. Docker, PostgreSQL 15

## Instalación

```bash
git clone https://github.com/{{usuario}}/{{repo}}.git
cd {{repo}}
{{comando de instalación, ej. npm install | pip install -e . | go mod download}}
```

## Uso rápido

```bash
# Ejemplo mínimo funcional
{{comando}} --input datos.csv --output datos.json
```

Salida esperada:

```json
{"ok": true, "registros": 42}
```

<!-- Si es una librería o API, agregar ejemplo de código real:
```javascript
import { ejemplo } from '{{nombre-paquete}}';

const resultado = ejemplo({ modo: 'rapido' });
console.log(resultado);
```
-->

## Configuración

<!-- Solo si el proyecto usa variables de entorno o flags. Si no, borrar. -->
Copiá el archivo de ejemplo y completá las variables:

```bash
cp .env.example .env
```

| Variable | Requerida | Default | Descripción | Ejemplo |
| --- | --- | --- | --- | --- |
| `PORT` | No | `3000` | Puerto donde corre el servidor | `3000` |
| `API_KEY` | Sí | — | Clave de acceso al servicio externo | `sk_live_...` |

## Desarrollo

<!-- Solo si se esperan contribuciones o el repo tiene tests/build.
     Comandos reales: tomarlos de package.json / Makefile / CI. -->

```bash
{{comando de tests}}
{{comando de build}}
{{comando de lint}}
```

## Contribuir

1. Hacé un fork y creá una rama (`git checkout -b feat/mi-cambio`).
2. Hacé commit de tus cambios (`git commit -m "feat: agrega nueva función"`).
3. Corré los tests (`{{comando de tests}}`).
4. Abrí un Pull Request describiendo el cambio.

Ver [`CONTRIBUTING.md`](CONTRIBUTING.md) para más detalle. <!-- Si no existe, borrar el enlace. -->

## Licencia

{{MIT}} — ver [LICENSE](LICENSE). <!-- Si es privado, indicar "Uso interno / propietario". -->

<!--
Secciones opcionales: incluirlas solo si existen y se van a mantener.
- Roadmap / Changelog: solo si hay dirección clara y actualizada.
- Créditos / Agradecimientos: solo cuando corresponda.

Reglas para quien edita este archivo:
- Borrar comentarios `<!-- -->` y reemplazar todo `{{...}}` antes de publicar.
- Nunca inventor comandos, versiones, variables, URLs ni funcionalidades: usar solo lo que está en el repo.
- Bloques de código siempre con lenguaje (`bash`, `python`, `json`) y sin `$` al inicio de los comandos.
- Si algo es desconocido: `<!-- TODO: completar {{dato}} -->` en vez de suponer.
-->
