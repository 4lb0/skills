---
name: readme
description: >
  Crea, audita y reescribe README.md de cualquier repositorio con un estándar
  verificable: inspecciona manifiestos, scripts, CI, variables de entorno y
  licencia para no inventar nada, clasifica cada dato como verificado, inferido
  o desconocido, y aplica un checklist de 16 reglas con severidades
  BLOCKER/WARN/INFO. Usar cuando el usuario pida crear, mejorar, curar, auditar
  o reescribir el README de un proyecto, o cuando mencione "README", "plantilla
  de README", "documentación del repo" o "README.tpl". Incluye plantilla lista
  para copiar en assets/README.tpl.
---

# Protocolo para agentes de IA: README.md

Estándar operativo para **generar, auditar y reescribir** el `README.md` de cualquier repositorio, sin importar lenguaje, framework, tamaño ni propósito. Aplica a OpenCode, Claude Code y cualquier agente con acceso al repo.

> La plantilla base lista para copiar está en `assets/README.tpl` (mismo directorio que este archivo).

## Principios

- **El README es la puerta de entrada, no la enciclopedia.** Debe responder en menos de 30 segundos: qué hace el proyecto, por qué importa y cómo se pone a funcionar.
- **Nada inventado.** Todo comando, versión, variable, URL o funcionalidad debe salir del repo o marcarse como faltante.
- **Verde antes que completo.** Un README corto y verificable vale más que uno extenso con secciones vacías.
- **Documentación profunda va a `/docs` o a la Wiki**, no al README.

## Clasificación de la información

Antes de escribir, cada dato técnico debe clasificarse:

| Tipo | Definición | Cómo se usa en el README |
| --- | --- | --- |
| **Verificado** | Surge de un archivo del repo (manifiesto, script, CI, `.env.example`, licencia). | Se escribe directo. |
| **Inferido** | Deducido razonablemente de la estructura o del stack. | Se redacta con cautela y se reporta como inferido. |
| **Desconocido** | No aparece en ningún archivo del repo. | No se inventa: `<!-- TODO: completar {{dato}} -->` y se lista como faltante para humano. |

## Orden de inspección del repositorio

Antes de auditar o escribir, recorrer en este orden y anotar de dónde sale cada dato:

1. **Manifiestos** (`package.json`, `pyproject.toml`, `Cargo.toml`, `go.mod`, `composer.json`, etc.) → nombre, versión, runtime, scripts.
2. **Lockfiles y configuración de entorno** → gestor de paquetes real y versión de runtime esperada.
3. **Scripts y tooling** (`Makefile`, `justfile`, `scripts/`, `.github/workflows/`) → comandos reales de instalación, ejecución, tests, build y lint.
4. **`.env.example` y código fuente** → solo las variables de entorno que realmente se leen (buscar `process.env`, `os.environ`, `os.getenv`, etc.).
5. **`LICENSE`, `CONTRIBUTING.md`, `docs/`** → verificar que existan antes de enlazarlos.
6. **README actual e historial git** → detectar información desactualizada, duplicada o redundante.

## Prohibiciones

- Prohibido inventar comandos, funcionalidades, requisitos, versiones, variables, URLs, licencias o pasos de instalación.
- Prohibido `$` o `>` al inicio de comandos de terminal: deben ser copiables tal cual.
- Prohibido usar bloques de código sin lenguaje declarado (`bash`, `python`, `json`, etc.).
- Prohibido enlazar rutas relativas a archivos inexistentes (`./docs/demo.gif`, `LICENSE`, `CONTRIBUTING.md`).
- Prohibido dejar secciones vacías, párrafos genéricos de bienvenida o marketing ("increíble proyecto que revoluciona...").
- Prohibidos badges decorativos: solo badges con información real y verificable (licencia, CI, versión).

## Secciones: cuándo incluir y cuándo omitir

| Sección | Incluir cuando | Omitir cuando |
| --- | --- | --- |
| Título (H1) + descripción | Siempre | Nunca |
| Badges | Existe licencia, CI o versión real | Son decorativos o no hay nada que mostrar |
| Visual / demo | Hay captura, GIF o demo funcional | No hay nada real |
| Descripción / problema | Siempre | Nunca |
| Features | Hay varias capacidades que el usuario debe conocer | Es una sola cosa o son detalles de implementación |
| Tabla de contenidos | El README supera ~150 líneas o tiene muchas secciones | El README es corto |
| Requisitos previos | Siempre | Nunca |
| Instalación | Siempre | Nunca |
| Uso rápido | Siempre (ejemplo mínimo funcional) | Nunca |
| Configuración | Usa variables de entorno o flags | No hay configuración |
| Desarrollo / tests | Se esperan contribuciones o el repo tiene tests/build/lint | Es un uso puramente final |
| Contribuir | Proyecto open source o admite colaboración | Proyecto privado sin colaboración externa |
| Licencia | Siempre (en privado: "uso interno / propietario") | Nunca |
| Roadmap | Hay dirección clara y se mantiene al día | No existe o va a quedar desactualizado |
| Créditos | Hay colaboradores o inspiraciones que acreditar | No aplica |

## Checklist verificable

El agente reporta cada fallo con severidad `BLOCKER` / `WARN` / `INFO`.

| # | Regla | Cómo verificar | Criterio de PASS | Severidad si falla |
| --- | --- | --- | --- | --- |
| 1 | Existe `README.md` en la raíz | `ls README.md` (case-insensitive) | Presente y no vacío (> 100 bytes) | BLOCKER |
| 2 | Título H1 con nombre del proyecto | Parsear markdown; primer heading = H1 | H1 presente, no vacío, no genérico | BLOCKER |
| 3 | Descripción en una línea | Texto entre H1 y el siguiente heading | ≤ 2 oraciones o ≤ 280 caracteres; responde "qué es" | BLOCKER |
| 4 | Sección de instalación | Heading que matchee `/instal|instalación|setup/i` + code fence con comando | Bloque no vacío | BLOCKER |
| 5 | Ejemplo de uso funcional | Heading `/uso|usage|quick ?start/i` + code fence con comando y salida esperada | Bloque no vacío | BLOCKER |
| 6 | Licencia declarada | Sección `/licen[cs]e/i`, badge de licencia o `LICENSE` enlazado | Al menos una, coherente con el archivo `LICENSE` del repo | BLOCKER |
| 7 | Cero datos inventados | Cruzar cada comando, versión, variable y feature contra manifiestos, scripts, código y CI | Todo dato existe en el repo o está marcado como `TODO` | BLOCKER |
| 8 | Comandos ↔ stack coherentes | Inferir gestor por archivos (`package.json`→npm/pnpm, `pyproject.toml`→pip/uv, `go.mod`→go) | Los comandos de instalación coinciden con el gestor detectado | WARN |
| 9 | Bloques copiables | Revisar code fences | Tienen lenguaje declarado y no llevan `$` ni `>` inicial | WARN |
| 10 | Enlaces válidos | Resolver links relativos (existe el target) y externos (HTTP 2xx/3xx) | 0 links rotos | BLOCKER (relativos) / WARN (externos) |
| 11 | Markdown bien formado | Parsear jerarquía H1→H2→H3 sin saltos y fences cerrados | Sin errores ni fences abiertos | WARN |
| 12 | Badges justificados | Buscar badges presentes vs. datos reales del repo | Cada badge aporta info real; si no hay badges no es fallo | WARN |
| 13 | Sin relleno ni secciones vacías | Buscar párrafos genéricos, marketing, secciones sin contenido | Cero relleno; secciones vacías eliminadas | WARN |
| 14 | Concisión de secciones esenciales | Contar palabras entre H1 y "Contribuir" | ≤ ~600 palabras (el resto va a `/docs`) | INFO |
| 15 | Tabla de contenidos | README > ~150 líneas | Presente (o justificada su ausencia) | INFO |
| 16 | Frescura | `git log -1 --format=%cs README.md` vs. último tag/release | Última edición < 12 meses o versión alineada | WARN |

## Orden de auditoría

Revisar de lo estructural a lo cosmético:

1. **Estructural** — reglas 1, 2, 3: ¿existe, se identifica, se entiende?
2. **Funcional** — reglas 4, 5, 7, 8: ¿se puede instalar y usar copiando y pegando, con datos reales?
3. **Legal** — regla 6: licencia.
4. **Calidad** — reglas 9, 10, 11, 12, 13, 14, 15: formato, enlaces, badges, concisión.
5. **Mantenimiento** — regla 16: frescura.

## Criterio de aprobación

- **PASS**: 0 `BLOCKER`.
- **PASS con WARN**: 0 `BLOCKER` y 1+ `WARN`/`INFO` (se listan como mejoras).
- **FAIL**: 1+ `BLOCKER`.

Si falta información crítica en el repo (no hay licencia, no queda claro cómo correrlo, no hay script de tests), **no asumir**: marcar `<!-- TODO: completar {{dato}} -->` y reportarlo como faltante que requiere decisión humana.

## Formato de salida del agente

### En modo auditoría

```
HALLAZGOS
- [BLOCKER] #4 Instalación: falta sección. Acción: agregar bloque con `pip install -e .`.
- [WARN]    #12 Badges: badge de CI que apunta a workflow inexistente. Acción: quitarlo o crearlo.
- [INFO]    #14 Concisión: 780 palabras en secciones esenciales. Acción: mover config a /docs.

VEREDICTO: FAIL (1 BLOCKER) | PASS | PASS con WARN
SIGUIENTE ACCIÓN: reescribir secciones 4 y 5 manteniendo datos reales del repo.
FALTANTES PARA HUMANO: [lista de datos que el agente no pudo verificar]
```

### En modo reescritura

Inspeccionar el repo, auditar contra este estándar y entregar:

1. **`README.md` final**, preservando toda la información verificada del original.
2. **Diff resumido** (qué se agregó, se movió, se eliminó y por qué, en 3–6 bullets).
3. **Preguntas abiertas / información faltante** que requiere input humano.
4. **Sin tocar código fuente ni otros archivos del repo.**

## Regla de oro

Un dato que no está en el repo no se escribe: se marca. Un README perfecto es el que le permite a la persona correcta entender el proyecto, confiar en él y dar el siguiente paso sin preguntarle nada al autor.
