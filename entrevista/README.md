# 🎤 entrevista

Simulador conversacional de entrevistas laborales con nivel profesional. Analiza
tu CV y el puesto al que querés aplicar, detecta el nivel, adapta el idioma y
simula una entrevista completa con scorecard interna, profundidad progresiva,
red flags, presión realista e informe final.

## Instalación

Requisitos: Node.js (para `npx`).

```bash
npx skills add https://github.com/4lb0/skills --skill entrevista
```

## Uso

Se activa cuando pedís practicar una entrevista, mencionás un puesto al que
querés aplicar o directamente decís que te entrevisten. Necesitás pasar:

1. **CV** (archivo, texto o link)
2. **Puesto al que aplicás** (JD, link o al menos título, empresa y stack)
3. **Modo** (opcional, por defecto `Full Interview`):
   - `Full Interview` — las 4 rondas completas
   - `Solo Behavioral / RRHH` — foco en STAR, cultura y manejo de conflictos
   - `Solo System Design / Arquitectura` — directo al pizarrón
   - `Live Coding / Refactoring` — resolver un problema de código en vivo
   - `Negociación Salarial` — discusión de oferta, equity y beneficios

Comandos disponibles durante la simulación:

- `/pausa` — detiene la entrevista para responder dudas
- `/pista` o `/hint` — orientación sin dar la respuesta completa
- `/skip` — salta la pregunta actual
- `/reiniciar` — vuelve a empezar desde el análisis del CV
- `/presion` — activa o desactiva el modo presión

Al final entrega un informe con scorecard por ronda, decisión simulada,
probabilidades de pasar cada etapa, fortalezas, áreas de mejora, red flags y
gaps entre tu CV y el puesto.

## Ver también

- [`SKILL.md`](SKILL.md) — instrucciones completas del skill.
- [README principal](../README.md)

## Licencia

[CC0 1.0 Universal](../LICENSE).
