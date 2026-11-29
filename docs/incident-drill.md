# Simulacro de incidente y recuperación — Semana 13

## Identificación y alcance

- Responsable: David Aguilar Rodríguez, Integrante 2.
- Rama evaluada: `week-13/incident-runbook-david`.
- SHA evaluado: `3b41a8b48031fbc6ee0bff58e47a24fc9e58bc62` (confirmado con `git rev-parse HEAD` antes de asociar el resultado manual).
- Datos: exclusivamente sintéticos; no se usaron credenciales, PII ni inventario real.
- Entorno: Windows PowerShell, `node v22.22.0`, `npm 10.9.4`, checkout local en `D:\PWA\PWA-Starter`.
- Aislamiento previsto: Playwright crea un contexto de navegador nuevo por prueba. El spec usa Edge en modo headless por defecto y enruta el remoto sintético en memoria.

## Hipótesis y contrato a comprobar

La hipótesis del simulacro es que una captura sintética guardada sin red conserva un registro `pending` y una operación en IndexedDB (`pwa-inspections`), sobrevive a una recarga atendida por el service worker y, al recuperar red, queda `synced` sin operaciones pendientes ni duplicación remota.

Esto corresponde a AC-03 y W13-02 de `docs/acceptance.md`. La aserción ejecutable prevista está en `tests/e2e/inspection-workspace.spec.ts`: inspecciona los stores `inspections` y `syncQueue`, recarga offline, espera `synced`, exige `operations: []` y finalmente comprueba `remoteOperations.size === 1` y `syncRequests === 1`.

## Estado previo y activación prevista

El flujo previsto por el spec es:

1. Abrir `/inspecciones` con conexión y esperar el formulario y el estado «Registros locales cargados».
2. Esperar un service worker activo, recargar una vez con conexión para cachear esa navegación y comprobar que el worker controla la página.
3. Desconectar el contexto de navegador, guardar la captura identificable `Laboratorio E2E sin conexión` y comprobar `pending` más una operación en `syncQueue`.
4. Recargar todavía offline y comprobar que la misma captura continúa en `pending`.
5. Restaurar la conexión y comprobar que la misma captura cambia a `synced`, que `syncQueue` queda vacía y que el transporte remoto observó exactamente una operación.

La recuperación esperada es automática: `InspectionWorkspace` escucha el evento `online` y llama a la sincronización. El botón **Sincronizar pendientes** es una alternativa manual; en el E2E se pulsa después de esperar `synced` para comprobar que no añade una segunda operación.

## Ejecución observada

### Verificación previa

| Comando (PowerShell, raíz del repositorio) | Observación |
| --- | --- |
| `git status -sb` | Rama correcta: `week-13/incident-runbook-david`; no mostró cambios iniciales. |
| `git rev-parse HEAD` | `3b41a8b48031fbc6ee0bff58e47a24fc9e58bc62`. |
| `npm test` | Completó correctamente todas las suites. Hubo avisos `MODULE_TYPELESS_PACKAGE_JSON`, sin fallo. Estas pruebas no sustituyen el flujo E2E en navegador. |

### Primer intento: activación de falla y bloqueo

Se ejecutó desde Windows PowerShell:

```powershell
npm run test:e2e
```

El comando ejecuta `npm run build && playwright test`. El build se detuvo antes de iniciar Playwright, con código de salida `1`:

```text
Failed to compile.
Error: EPERM: operation not permitted, mkdir 'D:\PWA\PWA-Starter\.next\static\chunks'
Build failed because of webpack errors
```

Por ello no se abrió `/inspecciones` ni se creó un contexto Playwright durante este primer intento. La causa concreta del `EPERM` quedó sin determinar.

## Diagnóstico

El fallo ocurrió al crear artefactos de build bajo `.next`, no en una aserción de la PWA ni en una solicitud de sincronización. La carpeta `.next` ya existía y su ACL mostraba permisos de modificación para el usuario/sandbox, pero la causa concreta de `EPERM` no quedó demostrada. No se eliminó ni alteró `.next`, dependencias, permisos, configuración ni pruebas, porque eso quedaría fuera del alcance del simulacro.

### Ejecución manual posterior: simulacro aprobado

Tras confirmar el SHA anterior con `git rev-parse HEAD`, David ejecutó manualmente desde Windows PowerShell, en `D:\PWA\PWA-Starter`:

```powershell
npm.cmd run test:e2e
```

El build de producción terminó correctamente y Playwright ejecutó dos pruebas con un worker. Resultado informado por la ejecución manual: `2 passed (14.3s)`.

- `persiste offline tras recargar y sincroniza una sola operación remota` pasó en `4.1 s`.
- `el rechazo de cámara conserva disponible el registro sin fotografía` pasó en `1.7 s`.

En el escenario offline aprobado, Playwright abrió `/inspecciones` online, esperó un service worker activo y realizó una recarga online para cachear esa navegación. Luego desconectó el contexto aislado, creó `Laboratorio E2E sin conexión`, verificó el mensaje de captura pendiente, la tarjeta `pending`, el registro correspondiente en `inspections` y una operación en `syncQueue`. Después recargó todavía offline y comprobó que la misma tarjeta continuó `pending`.

Al restaurar la red, la prueba esperó que esa tarjeta llegara a `synced` y que `syncQueue` quedara vacío. La sincronización fue automática al reconectar: la prueba no pulsó el botón para lograr `synced`. Solo después de esas aserciones pulsó **Sincronizar pendientes** para comprobar idempotencia: el remoto sintético conservó una sola clave (`remoteOperations.size === 1`) y recibió una sola solicitud (`syncRequests === 1`).

## Resultado de comprobaciones críticas

| Comprobación | Evidencia disponible | Estado |
| --- | --- | --- |
| Persistencia local tras guardar offline | El E2E comprobó `pending` en la tarjeta y en `inspections`, con una operación en `syncQueue`. | Ejecutado y aprobado. |
| Persistencia tras recargar offline | El E2E recargó sin red y comprobó que la misma tarjeta continuó `pending`. | Ejecutado y aprobado. |
| Recuperación automática al reconectar | Tras `context.setOffline(false)`, el E2E esperó `synced` sin pulsar antes el botón manual. | Ejecutado y aprobado. |
| Estado final `synced` | Aserción de la tarjeta identificable tras restaurar red. | Ejecutado y aprobado. |
| Cola vacía | `inspectLocalState(page)` verificó `operations: []`. | Ejecutado y aprobado. |
| Una sola operación remota | Tras la pulsación posterior de comprobación, `remoteOperations.size === 1` y `syncRequests === 1`. | Ejecutado y aprobado. |

## Contraste con aceptación y recuperación

Para el escenario offline ejecutado, las aserciones de AC-03 y W13-02 quedaron aprobadas en el SHA de la PWA evaluada, `3b41a8b48031fbc6ee0bff58e47a24fc9e58bc62`: persistencia offline tras recarga, recuperación automática, `synced`, cola vacía y una sola operación remota. El SHA `5960797f457cf172310e86a1147d9774d910452f` identifica la implementación de Marco; no representa una discrepancia con el SHA de la PWA sometida al E2E. El check público de Semana 13 faltaba en el checkout evaluado y, según el plan, corresponde a Dulce. El SHA final de la release queda para la integración del equipo. Este resultado se limita al contexto aislado, datos sintéticos y remoto en memoria del E2E; no certifica despliegue, persistencia remota tras reiniciar el proceso ni aceptación final de la release, que corresponde al equipo.

## Repetición manual si el fallo reaparece

Requisito previo: resolver el acceso bloqueado a `.next` sin borrar capturas del perfil de navegador usado para la PWA. En Windows PowerShell, desde `D:\PWA\PWA-Starter`, con Edge disponible (`Get-Command msedge`), repita el simulacro con un solo comando:

```powershell
npm.cmd run test:e2e
```

Si el primer comando vuelve a emitir `EPERM`, conserve la salida exacta y revise qué proceso mantiene `.next`; no borre datos del navegador como medida para ese fallo de build. Tras un build correcto, `npm.cmd run test:e2e` ejecuta el contexto aislado, la desconexión, la recarga offline, la reconexión y las aserciones de cola/remoto descritas arriba.
