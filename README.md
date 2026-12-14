# GHL Expert

Convierte a Claude Code en un experto en GoHighLevel. Le pides lo que quieres montar (workflows,
pipelines, formularios, encuestas, funnels, calendarios) y lo hace por ti desde el navegador: tú entras
en tu cuenta, Claude hace los clics, comprueba que todo queda guardado y no publica nada sin tu OK.

Usa el navegador de [gstack](https://github.com/garrytan/gstack) (MIT).

## Instalación (copia y pega en Claude Code)

```
Instálame la skill GHL Expert (ghl-expert) para montar automatizaciones en GoHighLevel desde el navegador. Hazlo tú paso a paso y pídeme permiso solo para instalar programas o cuando yo tenga que hacer algo:
1. Comprueba que tengo git y bun (`bun --version`). Si falta Bun, pídeme permiso e instálalo con `curl -fsSL https://bun.sh/install | bash`.
2. Si no existe ~/.claude/skills/gstack, instala gstack: `git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack && cd ~/.claude/skills/gstack && ./setup`
3. Instala la skill: `git clone --depth 1 https://github.com/alvaroaguado003/ghl-expert.git ~/.claude/skills/ghl-expert`
4. Añade a ~/.claude/CLAUDE.md (créalo si no existe) una sección «Navegador y GoHighLevel» que diga: «Usa /browse de gstack para navegar por la web. Para cualquier trabajo dentro de GoHighLevel, sigue la skill ghl-expert.»
5. Prueba: ejecuta `bash ~/.claude/skills/ghl-expert/abrir-ghl.sh`, espera a que yo entre en mi sub-cuenta y dime cuántos workflows ves en Automatización. No toques nada.
6. Termina con una línea por paso (hecho o fallido) y un ejemplo de frase para pedirte mi primera automatización.
```

## Cómo se usa

Pídeselo con tus palabras: «monta en GHL un workflow que mande un WhatsApp cuando alguien agenda»,
«¿por qué no se dispara el workflow de no-show?», «crea el pipeline de ventas con estas etapas».

Claude te pedirá primero qué no se puede tocar y te enseñará lo que va a montar antes de hacerlo.

## Qué hay dentro

| Archivo | Para qué |
|---|---|
| `SKILL.md` | Las reglas y cómo manejar la interfaz de GHL |
| `trampas.md` | Fallos conocidos de GHL con su arreglo. Crece cada vez que Claude encuentra uno nuevo |
| `abrir-ghl.sh` | Abre GHL en una ventana visible para que entres con tu cuenta |

## Actualizar

`git -C ~/.claude/skills/ghl-expert pull` (si Claude añadió trampas tuyas, guárdalas antes con `git stash`).

## Licencia

MIT. Ver `LICENSE`.
