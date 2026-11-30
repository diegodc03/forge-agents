# Paletas guardadas

La principal está marcada. Las demás están listas para cambiar en un estilo o en un proyecto concreto.

| Paleta | Colores originales | Estado | Ajustes para contraste AA |
| --- | --- | --- | --- |
| Stormy morning | `#6A89A7` `#BDDDFC` `#88BDF2` `#384959` | **Principal** | texto suave #6A89A7 oscurecido a #557390 para llegar a 4,5:1; fondo #F5F9FE y superficie oscura #27333F derivados de la paleta; colores de éxito, aviso y error añadidos con contraste AA |
| Ink wash | `#4A4A4A` `#CBCBCB` `#FFFFE3` `#6D8196` | Alternativa | acento #6D8196 oscurecido a #637689 para llegar a 4,5:1 con texto blanco; acento claro #A9B8C8 derivado para el modo oscuro |
| Mossy hollow | `#636B2F` `#BAC095` `#D4DE95` `#3D4127` | Alternativa | fondo #FBFCF2 derivado de #D4DE95; texto suave #555C27 derivado para contraste |

## Cómo cambiar de paleta

- **En un estilo del perfil:** pide en Claude Code "cambia el estilo panel a la paleta Ink wash" o sustituye los bloques de color de `tokens.css` por los de `paletas/ink-wash.css` (y los de `tokens.json` por `paletas/ink-wash.json`).
- **Solo en un proyecto:** lo mismo, pero en el `design/` del proyecto. Tu perfil no cambia.
- Las líneas `--panel-lateral-*` solo las usa el estilo panel; en el minimalista se pueden ignorar.
