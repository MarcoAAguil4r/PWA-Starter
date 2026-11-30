# Semana 13: organización y reparto de la release candidata

## Propósito

Integrar los componentes acumulados de las inspecciones PWA, ejecutar el flujo crítico, simular un incidente y documentar la aceptación de la release candidata. Toda la entrega debe usar datos sintéticos y producir evidencia reproducible.

La actividad suma 8 puntos: AC-01 instalación y build (2), AC-02 artefactos de release (3), AC-03 pruebas automatizadas (2) y AC-04 evidencia técnica individual (1).

## Mapa de archivos

| Tipo | Ubicación | Responsable principal |
|---|---|---|
| Contrato de entrega y rubrica | `docs/semana 13/ASSIGNMENT.md`, `docs/semana 13/evaluation.json` | Referencia común |
| Checks públicos de la actividad | `docs/semana 13/public-tests/` | Integrante 3 |
| Evidencia local de la plantilla | `docs/semana 13/evidence/individual.md` | Los tres integrantes |
| Manifiesto de la release | `docs/release-manifest.json` | Integrante 1 |
| Criterios y resultados de aceptación | `docs/acceptance.md` | Integrante 1 |
| Simulación de incidente | `docs/incident-drill.md` | Integrante 2 |
| Operación y recuperación | `docs/runbook.md` | Integrante 2 |
| Pruebas críticas del navegador | `tests/e2e/` | Integrante 3 |
| Ejecución, setup y evidencia | `README.md` | Integrante 3 |
| Evidencia individual consolidada | `evidence/individual.md` | Los tres integrantes |
| Workflow activo de feedback | `.github/workflows/week-13-w13-integrated-release.yml` | Integrante 3 |
| Copia de referencia del paquete | `docs/semana 13/.github/workflows/week-13-w13-integrated-release.yml` | Integrante 3 |

El workflow de GitHub Actions debe existir en `.github/workflows/` para ejecutarse. La copia dentro de `docs/semana 13/.github/workflows/` solamente conserva el paquete entregado y no reemplaza el workflow activo.

## Reparto entre tres integrantes

### Integrante 1 · Marco Antonio Aguilar Castillo

Responsable de **release y aceptación**.

- Crear `docs/release-manifest.json` con versión candidata, commit evaluado, componentes integrados, rutas críticas, datos sintéticos, dependencias declaradas, artefactos y restricciones.
- Crear `docs/acceptance.md` con trazabilidad requisito-comportamiento-prueba-evidencia.
- Verificar que AC-01 y AC-02 puedan demostrarse desde una instalación limpia.
- Definir los criterios de aceptación del flujo crítico sin números ni afirmaciones que no tengan medición ejecutable.
- Completar su sección en `evidence/individual.md`: decisión técnica, verificación, limitación y uso de IA.

Ramas sugeridas: `semana-13/marco-release-acceptance`.

Criterio de cierre: el manifiesto describe el mismo SHA evaluado y la aceptación distingue implementación verificada de limitaciones pendientes.

### Integrante 2 · David Aguilar Rodríguez

Responsable de **incidente y recuperación**.

- Crear `docs/incident-drill.md` con hipótesis, activación controlada, síntomas observables, acciones, resultados esperados, recuperación y evidencia.
- Crear `docs/runbook.md` con arranque, verificación, recuperación offline, sincronización, caché y detección de fallos.
- Simular una falla determinista sobre la PWA, preferentemente desconexión o transporte sintético de sincronización.
- Registrar una falla real, el diagnóstico y el resultado de recuperación sin PII ni datos reales.
- Revisar el `docs/acceptance.md` del Integrante 1 para evitar promesas que no tenga el flujo crítico.

Ramas sugeridas: `semana-13/david-incident-runbook`.

Criterio de cierre: el simulacro tiene pasos reproducibles, estado previo, condición de fallo, observación, recuperación y comprobación posterior.

### Integrante 3 · Dulce Acevedo Miguel

Responsable de **pruebas, CI y reproducibilidad**.

- Mantener y ampliar `tests/e2e/` con el flujo crítico que falla ante una regresión relevante.
- Mantener el flujo integrado offline-captura-recarga-sincronización usando datos sintéticos y contexto aislado.
- Actualizar `package.json`, scripts o configuración solo si es necesario para ejecutar la suite sin dependencias privadas.
- Colocar el workflow de Semana 13 en `.github/workflows/week-13-w13-integrated-release.yml` y verificar sus pasos en GitHub Actions.
- Actualizar `README.md` con requisitos de Node/npm, instalación limpia, ejecución, pruebas, build, `make verify`, workflow, reportes y limitaciones.
- Ejecutar el check público y coordinar la integración final y el SHA fijado.

Ramas sugeridas: `semana-13/dulce-e2e-ci`.

Criterio de cierre: `npm ci`, el build y las pruebas reproducibles terminan correctamente en limpio o cada bloqueo queda documentado con su comprobación equivalente exacta.

## Flujo de integración

1. Desde `main`, cada integrante crea su rama individual y evita trabajar directamente sobre `main`.
2. Primero se fijan contratos comunes: commit candidato, rutas críticas, escenario sintético y formato de evidencia.
3. El Integrante 1 integra primero el manifiesto y aceptación porque permiten fijar la definición de terminado.
4. El Integrante 2 documenta el incidente contra el comportamiento existente y no contra una simulación no implementada.
5. El Integrante 3 conecta pruebas y workflow una vez existan los criterios observables.
6. Una persona distinta realiza revisión cruzada de cada parte antes de integrar el PR.

## Verificación obligatoria

Desde la raíz del repositorio:

```bash
npm ci
npm run build
npm test
npm run test:e2e
make verify
bash "docs/semana 13/public-tests/check.sh"
```

En Windows sin Bash, se debe documentar en `README.md` y en la evidencia el equivalente exacto ejecutado. No sustituir un resultado bloqueado por una afirmación de aprobación.

## Entrega individual

Cada integrante debe completar su evidencia con:

- nombre y commit SHA evaluado;
- decisión técnica explicable;
- prueba ejecutada y resultado real;
- limitación o fallo diagnosticado;
- cambio que podría modificar o defender en vivo;
- herramienta de IA, propósito, fragmentos influenciados y validación humana.
