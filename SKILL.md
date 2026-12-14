---
name: ghl-navegador
description: Usar cuando haya que crear, cambiar o revisar algo dentro de GoHighLevel (GHL, HighLevel, LeadConnector) desde el navegador — workflows, pipelines y etapas, formularios, encuestas, funnels, calendarios, Custom Values, etiquetas o campos — o cuando en GHL un workflow no se dispara, entra dos veces, no guarda el cambio, un funnel sigue enseñando la versión vieja o un correo sale con variables vacías.
---

# GHL por el navegador

Claude trabaja dentro de la cuenta de GHL del usuario con el navegador de gstack (`/browse`), como lo
haría una persona, pero sin olvidarse de las trampas de la interfaz. **Principio:** se monta lo que el
usuario ha aprobado por escrito, se comprueba que ha quedado guardado y nada llega a un lead real sin
un OK explícito.

Requisito: gstack instalado en `~/.claude/skills/gstack` (https://github.com/garrytan/gstack).

## Antes del primer clic

1. **Perímetro.** Pregunta en qué sub-cuenta se trabaja y qué NO se toca (workflows publicados con
   leads, el sistema que ya funciona). Escríbelo arriba de `ghl-montaje.md` en la carpeta actual, junto
   con la ruta de esa carpeta: es desde donde se lanza siempre `$B`.
2. **Especificación escrita.** Pasos, activadores, textos de correos y WhatsApp, etapas y etiquetas van
   primero en un archivo, y el usuario lo aprueba. La interfaz de GHL nunca es la fuente de los textos.
3. **Sesión.** El usuario entra él mismo, con su contraseña y su 2FA:
   ```bash
   bash ~/.claude/skills/ghl-navegador/abrir-ghl.sh
   ```
   Espera a que diga en el chat que ya está dentro de la sub-cuenta. Después, en cada comando:
   ```bash
   export BROWSE_PARENT_PID=0; B=~/.claude/skills/gstack/browse/dist/browse
   ```
   Lanza siempre `$B` desde la misma carpeta: desde otra arranca un navegador nuevo sin sesión y parece
   que «se ha caído». Si responde «headed mismatch», repite el comando con `--headed`. Nunca
   `disconnect`, `restart` ni `stop` a mitad de trabajo, ni `newtab`/`closetab`.

## Reglas que no se saltan

| Regla | Lo que el agente se dice para saltársela |
|---|---|
| Publicar, despublicar, enviar o activar algo necesita un OK del usuario en este chat, sobre ese elemento concreto | «Ya me aprobó la especificación» o «me dijo que confía en mí»: aprobar el contenido no es aprobar la publicación |
| No se borra nada: se pasa a borrador y se archiva | «Está duplicado, sobra»: lo decide el usuario |
| Las pruebas, con un contacto propio del usuario (si no tiene, créalo con su correo y su teléfono, con su OK) | «Es solo un envío de prueba»: a un lead real no hay prueba que valga |
| Tokens y contraseñas nunca en el chat ni en un archivo. Si ya lo pegó en el chat, avísale de que queda en el historial | «Lo apunto para no volver a pedirlo»: que lo pegue él en GHL |
| Antes de cambiar algo que ya existe (workflow, calendario, formulario), copia de cómo estaba en `ghl-montaje.md` | «Solo cambio un campo»: la API de GHL reinicia lo que no mandas |

Los workflows nuevos nacen en borrador: se quedan así hasta el OK. Si el usuario tiene prisa, dale un
resumen de cinco líneas (activador, pasos, a quién llega) para que apruebe en un minuto.

## Manejar la interfaz

| Situación | Qué hacer |
|---|---|
| Workflows, formularios y encuestas | Están en iframes: `$B frame --url client-app-automation-workflows` (o el que toque). Para `goto`, antes `$B frame main` |
| `fill` no cambia el valor | Setter nativo de `value` + `dispatchEvent(new Event('input', {bubbles:true}))` |
| Cuerpo de un correo | Es Tiptap: `document.querySelector('.ProseMirror').editor.commands.setContent(html)`; deja `<p><br></p>` entre párrafos |
| Un botón no responde al clic | Enfócalo y pulsa Enter; si es un desplegable, prueba un clic real (`$B click`) en vez de uno por JS |
| No encuentras un paso en el lienzo | El lienzo solo pinta lo visible: «Ajustar a la pantalla / Fit to Screen» |
| `$B js` devuelve una promesa vacía | No espera promesas: guarda el resultado en `window.__r` y léelo con otro `$B js` |
| Las capturas de pantalla se cuelgan | Trabaja leyendo el DOM |

## Cuando algo falla

| Síntoma | Causa habitual | Arreglo |
|---|---|---|
| «Guardado», pero al recargar el cambio no está | Workflow publicado o ajustes del workflow: no se guardan solos | Pulsar Guardar en la cabecera y recargar |
| El funnel sigue enseñando la versión vieja | Guardar no publica | Guardar → Publicar → abrir la URL del dominio |
| El workflow de no-show no salta al mover la oportunidad | Mover de etapa no cambia el estado de la cita | Marcar la cita como «No asistió» |
| El workflow no se dispara | Dos calendarios en un activador, oportunidad creada por upsert o reentrada apagada | Un activador por calendario (se combinan con O); añadir «Se ha creado la oportunidad»; probar con un contacto nuevo |
| Entra dos veces | Los workflows nuevos nacen con reentrada activada | Apagar reentrada y «clientes potenciales en bloque», y Guardar |
| Variable vacía en un correo de cita | `appointment.assigned_user.*` | Usar `appointment.user.*` |
| Un paso acaba fuera de su rama | Lo que va tras un «Si / si no» no se cuelga solo | Colgarlo de cada rama y revisar las conexiones antes de publicar |

Más trampas, con su arreglo: [trampas.md](trampas.md). Léelo antes de tocar workflows, citas o WhatsApp.

## Al terminar cada pieza

1. Recarga la página y comprueba que sigue ahí: pasos, activadores e interruptor de publicado.
2. Apunta en `ghl-montaje.md`: qué montaste, su ID (sale en la URL), si está probado y qué falta.
3. Trampa nueva de GHL: añádela a `trampas.md` en una línea, sin datos del cliente.
