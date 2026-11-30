# Expediente de liberación

## Identificación

- Actividad: `w13-integrated-release`
- Versión candidata: `week-13-candidate`
- Canal: `release académico / demostración sintética`
- Repositorio: <https://github.com/MarcoAAguil4r/PWA-Starter>
- Rama integrada: `main`
- SHA integrado antes del commit de liberación: `e735b6d041466407f07aa101a5586b306532e8a2`
- Etiqueta final: `week-13-final`

## Notas de versión

La release integra el manifest y shell PWA, el service worker offline, el flujo SSR/CSR, la captura y cola IndexedDB, la sincronización idempotente, las capacidades del dispositivo, los controles de privacidad y seguridad, la documentación de incidente y recuperación, las pruebas E2E y el workflow de verificación.

## Canal e instalación

Canal: fuente publicada en GitHub. No corresponde a una tienda de aplicaciones ni a despliegue institucional de producción.

```powershell
git clone https://github.com/MarcoAAguil4r/PWA-Starter.git
cd PWA-Starter
npm ci --ignore-scripts --no-audit --no-fund
npm test
npm run build
npm run test:e2e
npm run verify
```

Requisitos: Node.js 22.18 o posterior y npm 10 o posterior. Edge o Chrome instalado para E2E. Playwright usa los navegadores locales existentes.

## Inventario

- `docs/release-manifest.json`: componentes, rutas críticas, límites y verificación.
- `docs/acceptance.md`: trazabilidad AC-01 a AC-04.
- `docs/incident-drill.md`: simulacro offline reproducible.
- `docs/runbook.md`: operación y recuperación.
- `tests/e2e/inspection-workspace.spec.ts`: flujo crítico en navegador.
- `evidence/week-13/engineering.json`: justificación técnica del equipo.
- `evidence/week-13/individual.json`: evidencia individual de los tres integrantes.
- `reports/week-13/artifact-inspection.json`: integridad, procedencia y distribución.
- `release/checksums.txt`: identificadores SHA-256 de los artefactos.

## Cumplimiento y preparación pública

Los datos son sintéticos. No se incluyen credenciales, tokens, PII ni configuraciones privadas. `robots.txt` evita indexación de `/api/`. IndexedDB no es cifrado ni un almacén de secretos. El endpoint sintético conserva estado solo mientras vive el proceso de Next.js. La publicación pública exige HTTPS y revisión separada de CSP, autenticación, autorización y persistencia externa antes de cualquier uso institucional real.

## Evidencia de aceptación

- Instalación limpia: `npm ci --ignore-scripts --no-audit --no-fund` completó.
- Pruebas unitarias/integración: todas las suites de `npm test` pasaron.
- Build de producción: `npm run build` compiló correctamente.
- E2E: 2 pruebas aprobaron, incluyendo recarga offline, cola pendiente, sincronización idempotente y cámara denegada.
- Verificación: `npm run verify` terminó con `Verificación técnica: pass`.
- Check público: `PUBLIC_OK`.
- La comprobación Bash directa no estuvo disponible en el entorno Windows; el equivalente ejecutado fue `npm run verify` y su check público.

## Rollback

Conservar `week-13-final` como referencia de la versión fallida y desplegar el último lanzamiento aprobado conocido. Si la falla afecta caché o IndexedDB, seguir `docs/runbook.md`: registrar el estado observado, preservar `inspections` y `syncQueue`, copiar los registros sintéticos necesarios y restaurar el service worker sin borrar datos antes del diagnóstico. Revertir solo con un commit nuevo y ejecutar `npm ci`, `npm test`, `npm run build`, `npm run test:e2e` y `npm run verify`; no borrar ni modificar el tag final durante la recuperación.
