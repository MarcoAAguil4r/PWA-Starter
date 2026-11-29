# Runbook de operación y diagnóstico de la PWA

## Alcance seguro

Esta guía aplica a la demo de inspecciones con datos sintéticos. No introduzca datos personales, credenciales ni inventario real. La cola y las capturas se guardan en IndexedDB del perfil de navegador y no son un almacén secreto ni un respaldo institucional.

## Arranque y comprobación básica

En Windows PowerShell, desde `D:\PWA\PWA-Starter`:

```powershell
node --version
npm.cmd --version
npm.cmd run build
npm.cmd run start
```

Abra `http://127.0.0.1:3000/inspecciones`. Compruebe que aparece «Registrar inspección sintética», que el estado indica «Registros locales cargados. La conexión está disponible.» y que puede guardar una captura con valores sintéticos. Al guardar con red, revise que la tarjeta de la captura termine en `synced`.

Para la verificación automatizada disponible:

```powershell
npm.cmd test
npm.cmd run test:e2e
```

`npm.cmd run test:e2e` construye producción e inicia `next start` para que el service worker pueda registrarse; usa un contexto de navegador aislado. Requiere Node >= 22.18, npm >= 10 y Edge (predeterminado) o Chrome instalados. Para repetir el simulacro use únicamente `npm.cmd run test:e2e`.

## Antes de limpiar datos: proteger capturas pendientes

Revise primero las capturas pendientes desde el mismo perfil y el mismo origen donde las guardó. «Borrar datos del sitio» o «Clear storage» puede eliminar IndexedDB y, con ella, capturas `pending` y su cola. Una ventana privada usa almacenamiento separado, por lo que no permite revisar ni preservar las capturas del perfil original. Desregistrar el service worker afecta el funcionamiento offline, pero por sí solo no elimina IndexedDB.

1. Conserve abierto el perfil y la pestaña afectados; no cierre ni recargue si aún debe preservar el estado para revisión.
2. Anote o capture el identificador, ubicación sintética, hora y estado de cada tarjeta `pending`/`conflict`.
3. En DevTools > Application > IndexedDB > `pwa-inspections`, revise los stores `inspections` y `syncQueue`. Verifique que cada pendiente tenga su `id`, `idempotencyKey` y payload; exporte/copie esa evidencia solo con datos sintéticos y según las reglas del curso.
4. Intente recuperar red y pulse **Sincronizar pendientes**. Espere el resultado antes de considerar cualquier limpieza.
5. Solo con autorización y después de documentar/respaldar las capturas pendientes, limpie los datos del sitio; la limpieza elimina la recuperación local.

## Si `/inspecciones` no abre sin red

1. Primero abra `/inspecciones` con conexión en el build de producción y espere a que se registre el service worker. Recargue una vez con conexión: la navegación debe quedar disponible para el worker.
2. En DevTools > Application > Service Workers, confirme que `/sw.js` esté activo y controle la página. En Cache Storage, busque las cachés `pwa-*` y una entrada de `/inspecciones` junto con recursos `/_next/static/`.
3. Desconecte la red y recargue. Si aparece «Sin conexión» con HTTP 503, no hay una copia válida de esa ruta: vuelva a conectarse, cargue `/inspecciones` correctamente y repita la recarga online antes de volver a probar offline.
4. Verifique que se esté probando producción (`npm.cmd run build` seguido de `npm.cmd run start`): el registro del worker está limitado a producción. Revise la consola por errores de registro, caché o chunks de `/_next/static/`.
5. No espere que el worker resuelva `/api/`: por diseño no cachea ni intercepta API, métodos distintos de GET ni otros orígenes.

## Si una captura sigue `pending` tras reconectar

1. Confirme conexión real y que el navegador emitió estado online; espere el mensaje «Conexión recuperada; procesando cola local…».
2. Pulse **Sincronizar pendientes** una sola vez. La aplicación usa un cerrojo por pestaña para evitar ejecuciones simultáneas y mantiene la misma `idempotencyKey` al reintentar.
3. Revise el aviso visible (`role="alert"`) y la consola. Si aparece error de IndexedDB, no limpie datos: documente el error y preserve los stores como se indicó antes.
4. En IndexedDB, compruebe `syncQueue`: mientras siga la operación, el registro debe continuar `pending`. Tras éxito, la tarjeta debe mostrar `synced` y la operación correspondiente debe desaparecer de `syncQueue`.
5. Si hay `conflict`, no sobrescriba manualmente la versión local o remota: la aplicación conserva ambas y debe revisarse el conflicto. Si el transporte falla de forma recuperable, puede programar reintentos (hasta cinco); un fallo no recuperable se informa explícitamente.
6. Recuerde que el endpoint `/api/inspections/sync` es sintético y su estado remoto existe solo mientras vive el proceso `next start`. Si se reinició ese proceso, regístrelo como limitación antes de repetir la prueba.

## Evidencia mínima para un incidente

Registre SHA (`git rev-parse HEAD`), navegador y versión, comandos, estado de red, texto de errores, estado de la tarjeta, contenido/contadores de `inspections` y `syncQueue`, y si la recuperación fue automática (`online`) o manual (botón). Para idempotencia, no basta con ver `synced`: confirme también cola vacía y que el transporte remoto recibió una sola operación para la misma `idempotencyKey` mediante el E2E.
