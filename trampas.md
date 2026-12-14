# Trampas de GHL ya conocidas

Una línea por trampa: qué pasa → qué hacer. Añade las nuevas al final de su sección, sin datos de
ningún cliente.

## Workflows

- Un workflow **publicado** no se guarda solo (el borrador sí dice «Guardado») → pulsar Guardar.
- «Permitir reentrada» y «clientes potenciales en bloque» no se guardan solos → Guardar en la cabecera.
- Los workflows nuevos nacen con **reentrada activada** → apagarla en los de un evento por contacto.
- «Test workflow» respeta las esperas reales y no hace reentrar a quien ya está dentro → probar con un contacto nuevo.
- Las esperas en **horas tienen tope de 23** → usar días.
- «Quitar del workflow» viene con «Workflow actual» marcado, que corta el propio flujo → elegir el otro workflow.
- «Si / si no»: el valor de etiqueta admite **una sola** (la segunda borra la primera) → varias condiciones con Y, o segmentos para O.
- «Fase del pipeline» en un «Si / si no» solo sale con una oportunidad en contexto (activador de cambio de fase) → con activador de etiqueta no está.
- El lienzo antepone «#1 », «#2 »… a los nombres de los pasos → buscar con `includes`, no `startsWith`.
- «Sacar de otro workflow» necesita que el destino exista → montar primero el destino.
- Con un cambio sin guardar, `goto` y `reload` chocan con `beforeunload` y la página **parece** recargada sin moverse → guardar antes de navegar.

## Pipelines y oportunidades

- Mover una oportunidad de etapa **no cambia el estado de la cita** ni dispara los workflows de «Estado de la cita» → marcar la cita (asistió, no asistió, cancelada).
- Si la oportunidad entra por upsert, «Cambio de fase» no salta → añadir el activador «Se ha creado la oportunidad».
- Las etapas ganadas o perdidas desaparecen del filtro «Oportunidades abiertas».

## Citas y calendarios

- Un activador de cita admite **un solo calendario** (elegir otro reemplaza al anterior) → un activador por calendario.
- El PUT de calendario por la API **reinicia lo que no se manda** → mandar la configuración entera (tiempos, horario, formulario, redirección) tras copiar la anterior.
- Una cita confirmada de un usuario quita ese hueco en los demás calendarios donde está ese usuario; una en «No asistió» no ocupa hueco.
- Las horas de citas que da la API vienen en la zona de la **sub-cuenta** sin indicarlo → convertir con la zona de la sub-cuenta, no la del servidor.

## Contactos, formularios y funnels

- En funnels, **Guardar no publica**: el dominio sirve lo último publicado → Guardar, Publicar y abrir la URL del dominio.
- Desduplicación solo por teléfono: cada respuesta por correo crea un contacto nuevo → Ajustes → Perfil de empresa → Teléfono + Email.
- Webhook entrante «crear o actualizar contacto» con campos mapeados que llegan vacíos: **borran** lo que había → mapear solo campos que siempre llegan.
- Teléfono en texto libre guarda números sin prefijo, inválidos para WhatsApp → campo de teléfono nativo con selector de país.
- Un usuario de agencia no se puede crear dentro de la sub-cuenta («ya existe») → Ajustes de agencia → Usuarios → editar → añadir sub-cuentas.

## Correos y WhatsApp

- `{{appointment.*}}` sale vacío en un workflow sin cita en contexto → copiar la cita a campos del contacto.
- `appointment.assigned_user.*` sale vacío → `appointment.user.*`.
- Plantillas de WhatsApp que empiezan o acaban con variable se rechazan → empezar por «Hola {{nombre}}».
- Meta pasa a Marketing las plantillas que suenan a promoción → aceptarlo y añadir botón de baja.
