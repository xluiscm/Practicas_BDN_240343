# Resultados de pruebas

- Rama actual: CongresoNEXT26; repositorio original, sin modificar archivos ajenos a la carpeta del congreso.
- Archify 3.2.0: `finalize` pasó validate, deliver, check y browser-check. Recibos en `archify/`.
- `node --check CongresoNEXT26/assets/js/app.js`: aprobado.
- La diapositiva de `01-machine-learning-salud.webp` fue revisada visualmente y muestra el título y nombre de la ponente.
- Pendiente: comparación completa contra el PDF, inspección individual de las fotografías restantes, pruebas funcionales y visuales del sitio en navegador y distintas resoluciones, importación/exportación, accesibilidad y revisión de consola.
- Pendiente: texto íntegro del prompt maestro, fotografías de ponentes cuando sea posible y reflexiones personales.

No se ha creado commit ni publicado la rama; estas pruebas no justifican declarar terminada la entrega.

## Rediseño visual

Chrome mediante protocolo DevTools: 12 capturas, seis tamaños (1920×1080, 1440×900, 1280×720, 768×1024, 390×844 y 360×800) en ambos temas. En cada caso se detectaron 26 tarjetas, 20 evidencias y ningún desbordamiento horizontal medido. Detalles en `visual.json`; capturas en `capturas/`. Se revisaron visualmente las portadas claras de escritorio y móvil. No se ha completado una auditoría WCAG integral ni una revisión visual de todas las secciones o funciones.
