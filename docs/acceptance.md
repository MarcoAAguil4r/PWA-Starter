# Aceptación de la release candidata - Semana 13

## Alcance aprobado

Esta aceptación valida una release candidata de la PWA de inspecciones para datos sintéticos. El flujo aprobado integra el shell, el service worker, el almacenamiento local, el tránsito offline y la recuperación de sincronización. No constituye una autorización para usar datos reales de estudiantes, personal o laboratorios.

## Criterios de aceptación

| ID | Requisito | Comportamiento observable | Evidencia ejecutable o inspeccionable | Estado |
|---|---|---|---|---|
| AC-01 | Instalación limpia y build | Con Node >=22.18 y npm >=10, un checkout limpio instala y compila | `npm ci`, `npm run build`, `make verify` | Pasó en el entorno local: `npm ci`, `npm test`, `npm run build` y `make verify` |
| AC-02 | Artefactos de release | El manifiesto, aceptación, simulacro, runbook y pruebas E2E existen | `test -e` en `evaluation.json`, check público Semana 13 | Parcial: manifiesto y aceptación existen; faltan simulacro y runbook |
| AC-03 | Comportamiento crítico | Una captura válida persiste, sobrevive recarga offline y sincroniza una sola vez | `tests/e2e/inspection-workspace.spec.ts`, suite `npm test` | Parcial: ya existe el E2E acumulado; debe ejecutarse en el commit candidato |
| AC-04 | Ingeniería y evidencia | El evaluador puede relacionar decisión, prueba, limitación y SHA | `docs/release-manifest.json`, `evidence/individual.md`, resultado de CI | Pendiente de fijar el SHA final |
| W13-01 | Datos sintéticos | Ningún caso usa PII real, credenciales ni inventario real | revisión de fixtures y check público sin coincidencias secretas | Debe revisarse en la integración |
| W13-02 | Recuperación offline | Al restaurar red, una operación pendiente termina como `synced` y no queda duplicada | prueba Playwright offline/sincronización | Pendiente de ejecución final |
| W13-03 | Permiso denegado | Si la cámara rechaza permiso, el registro sigue disponible sin fotografía | caso E2E existente de cámara denegada | Pendiente de ejecución final |
| W13-04 | Seguridad básica | Entradas inválidas no se aceptan y el transporte rechaza esquemas malformados | `tests/security.spec.ts`, `tests/sync.spec.ts` | Ejecutable y acumulado en `npm test` |

## Flujo crítico aceptado

1. Abrir `/inspecciones`.
2. Esperar a que el registro local esté disponible.
3. Completar ubicación, responsable, resumen y hallazgos con valores sintéticos.
4. Confirmar que una captura offline queda visible como `pending` y que su operación persiste en IndexedDB.
5. Recargar con la navegación protegida por el service worker.
6. Restaurar conectividad y ejecutar la sincronización.
7. Confirmar estado `synced`, cola vacía y una sola operación remota para la clave idempotente.

El flujo se considera aceptado solo si las comprobaciones observables pasan en el mismo commit indicado en el manifiesto y la evidencia.

## Criterios negativos

- Una respuesta remota obsoleta no debe reemplazar una edición local reciente.
- Una clave idempotente reutilizada no debe crear una operación remota adicional.
- El rechazo de cámara no debe impedir guardar el registro sin fotografía.
- JSON malformado o campos fuera de límites no deben aplicarse al transporte sintético.
- El worker no debe cachear rutas `/api/` ni respuestas de otros orígenes.

## Evidencia de rechazo o bloqueo

Un bloqueo de entorno se registra, no se convierte en aprobación implícita. La evidencia debe indicar:

- versión exacta de Node y npm;
- comando ejecutado;
- código de salida y texto relevante;
- equivalente multiplataforma empleado;
- commit SHA evaluado;
- limitación residual.

## Decisiones y límites

- El endpoint de sincronización es sintético y reside en memoria; reiniciar el proceso elimina su estado remoto.
- IndexedDB aporta persistencia local al navegador, pero no cifrado ni autenticación.
- Las pruebas E2E deben usar contexto aislado y datos sintéticos.
- La medición HTTP y el build no verifican un despliegue, TLS, LCP o resultados reales de Core Web Vitals.

## Preparación para integración

Antes de marcar la aceptación como completa, los responsables deben:

1. Registrar el SHA final en `docs/release-manifest.json` y en `evidence/individual.md`.
2. Ejecutar las pruebas locales y el workflow en GitHub Actions.
3. Adjuntar o publicar el reporte de CI correspondiente.
4. Completar el simulacro de incidente y el runbook con observaciones reales.
5. Revisar que no haya secretos, PII ni respuestas de quizzes en el diff.
