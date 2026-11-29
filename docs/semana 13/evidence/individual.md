# Evidencia individual

- Estudiante: Marco Antonio Aguilar Castillo
- Matrícula: 3523110229
- Rama: `wee13-Marco`
- Commit SHA de implementación evaluado: `5960797f457cf172310e86a1147d9774d910452f`.
- Contribución concreta: creé `docs/release-manifest.json` con componentes integrados, flujo crítico, datos sintéticos, verificación y límites; y `docs/acceptance.md` con criterios AC-01 a AC-04 y trazabilidad requisito-evidencia.
- Decisión técnica que puedo explicar: el manifiesto describe un estado candidato sin afirmar aprobación técnica. Los criterios pendientes usan "pendiente de ejecución" y enlazan las pruebas reales existentes; esto evita confundir presencia de archivos con comportamiento aprobado.
- Prueba que ejecuté y resultado: validé el JSON de `docs/release-manifest.json` con `node -e "JSON.parse(...)"`; la salida confirmó `release-manifest.json: JSON válido`. `npm ci` terminó correctamente. `npm test` pasó todas las suites. `npm run build` creó el build de producción sin errores. `make verify` terminó con `Verificación técnica: pass`.
- Limitación o fallo diagnosticado: en esta integración todavía quedan pendientes el simulacro de incidente, el runbook y el reporte final de CI, cuya propiedad corresponde a otros integrantes. Los estados del manifiesto y la aceptación documentan esos límites en vez de convertirlos en resultados aprobados.
- Cambio que podría defender o modificar en vivo: puedo explicar y modificar el manifiesto, el flujo crítico, la trazabilidad de aceptación y los criterios negativos sin introducir datos reales ni cambiar el alcance institucional.
- Uso declarado de IA: utilicé GitHub Copilot como apoyo para analizar el paquete, ordenar el mapa de artefactos y redactar manifiesto y aceptación. Revisé manualmente los archivos, validé el JSON y separaré afirmaciones probadas de pendientes.

## Semana 13 — David Aguilar Rodríguez, Integrante 2

- **Rama y SHA evaluado:** `week-13/incident-runbook-david`; `3b41a8b48031fbc6ee0bff58e47a24fc9e58bc62`.
- **Contribución concreta:** redacté `docs/incident-drill.md` y `docs/runbook.md` para el simulacro offline, la recuperación, el diagnóstico de caché/IndexedDB y la protección de capturas pendientes.
- **Decisión técnica que puedo explicar:** separé contrato implementado de evidencia observada. El runbook prioriza preservar IndexedDB y la `idempotencyKey` antes de limpiar datos; el simulacro solo afirma las aserciones que realmente se ejecutaron.
- **Prueba ejecutada y resultado:** tras confirmar `git rev-parse HEAD` = `3b41a8b48031fbc6ee0bff58e47a24fc9e58bc62`, ejecuté manualmente `npm.cmd run test:e2e` en Windows PowerShell. **Ejecuté personalmente `npm.cmd run test:e2e` desde PowerShell y observé el resultado `2 passed (14.3s)`.** El build terminó correctamente y Playwright, con un worker, registró el flujo offline/idempotente en 4.1 s y el rechazo de cámara en 1.7 s. El intento previo con `npm run test:e2e` queda registrado como antecedente histórico: falló durante build con código 1 y `EPERM: operation not permitted, mkdir 'D:\\PWA\\PWA-Starter\\.next\\static\\chunks'`; su causa no quedó determinada.
- **Resultado y limitación:** para el escenario offline E2E quedaron aprobadas la captura `pending` en IndexedDB/cola, persistencia tras recarga offline, recuperación automática a `synced`, cola vacía y una sola operación remota. El botón manual se pulsó solo después de `synced` para comprobar idempotencia, no para recuperar. `5960797f457cf172310e86a1147d9774d910452f` identifica la implementación de Marco y `3b41a8b48031fbc6ee0bff58e47a24fc9e58bc62` la PWA evaluada. El check público faltaba en el checkout evaluado y corresponde a Dulce según el plan; el SHA final de la release queda para la integración del equipo. El resultado no certifica despliegue ni aceptación final de release.
- **Cambio que puedo defender en vivo:** puedo explicar los pasos de conservación de una captura `pending`, cómo inspeccionar `inspections`/`syncQueue`, y cómo distinguir la recuperación automática por `online` de la sincronización manual.
- **Uso declarado de IA:** utilicé Codex para inspeccionar el flujo, ejecutar las verificaciones disponibles y redactar la documentación. Revisé los resultados y la documentación; la revisión final de los documentos queda a mi cargo.

