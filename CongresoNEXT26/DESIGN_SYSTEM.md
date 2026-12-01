# Sistema visual · Congreso NEXT UTXJ 2026

La interfaz usa dos temas con la misma estructura: Arctic Technology (`light`) y Midnight Technology (`dark`). La preferencia guardada tiene prioridad sobre `prefers-color-scheme`; un script en el encabezado aplica el tema antes de cargar estilos. El selector guarda la elección localmente.

| Token | Claro | Oscuro |
|---|---|---|
| Fondo | #F5F7FA | #0B1120 |
| Superficie | #EDF2F7 | #111827 |
| Tarjeta | #FFFFFF | #1E293B |
| Hover | #E2E8F0 | #293548 |
| Borde | #D5DFE8 | #334155 |
| Primario | #0F766E | #2DD4BF |
| Primario hover | #115E59 | #5EEAD4 |
| Secundario | #2563EB | #60A5FA |
| Texto principal | #0F172A | #F1F5F9 |
| Texto secundario | #475569 | #B2C0D2 |
| Texto sobre primario | #FFFFFF | #042F2E |

Las categorías se distinguen mediante etiquetas y bordes: azul para virtuales, turquesa para presenciales, violeta para magistrales, ámbar para talleres, esmeralda para PEI y rosa para clausura. Se eligieron variantes para mejorar legibilidad. Las fuentes usan Inter/Manrope si están instaladas, con fuentes locales del sistema como alternativa; horarios usan tipografía monoespaciada.

Los componentes usan variables semánticas, superficies discretas, foco visible y transiciones de 200 ms. El visor conserva un marco fijo y `object-fit: contain`. Se respeta `prefers-reduced-motion`. Archify conserva su HTML original y sus propios estilos; la tarjeta de acceso y la línea de tiempo detallada de la página utilizan el sistema visual del sitio. La preferencia del sitio no se sincroniza con el visor independiente de Archify.

Las capturas y mediciones automáticas están en `pruebas/capturas/` y `pruebas/visual.json`. No sustituyen una auditoría completa de accesibilidad o una revisión visual de todas las secciones.
