# Mi experiencia en el 2.º Congreso Internacional NEXT UTXJ 2026

Bitácora de Luis Felipe Cázarez Márquez, Tecnologías de la Información, Universidad Tecnológica de Xicotepec de Juárez. Congreso del 23 al 27 de noviembre de 2026. Rama: `CongresoNEXT26`.

## Ejecución

Desde la raíz del repositorio, con Node.js instalado:

```sh
python -m http.server 8080
```

Abrir `http://localhost:8080/CongresoNEXT26/`. También sirve cualquier servidor HTTP estático, por ejemplo `python -m http.server 8080` si Python está disponible. También puedes abrir `index.html` directamente: la galería usa `data/contenido.js` y no necesita `fetch`.

## Contenido y fuentes

La interfaz usa HTML, CSS y JavaScript sin frameworks. `archify/congreso.timeline.json` es el candidato Timeline y `archify/congreso.timeline.html` es el resultado original generado con Archify 3.2.0; los archivos de recepción registran las validaciones. El detalle de las actividades procede de la declaración del estudiante y requiere cotejo completo con `documentos/programa-oficial.pdf`. Los datos de PEI se contrastaron con el README local de Taltech_PEI; se presenta como proyecto en desarrollo. Se incorporó una fotografía de un cuaderno del taller rotulado «Sesión 2»; la sesión y fecha de la fotografía están pendientes de aclaración y no prueban asistencia a esa sesión. El inventario `data/evidencias.json` conserva los nombres originales y el grado de certeza de cada fotografía. Los archivos en `evidencias/` no fueron reemplazados.

El viernes se señala la presentación de PEI como confirmada y las conferencias como programación pendiente de confirmación individual. No se atribuye una conferencia a una fotografía sin suficiente evidencia. Las fotografías no confirman por sí solas la asistencia.

## Reflexiones

Puedes editar las conclusiones en la página. «Guardar» conserva un borrador solo en ese navegador. Exporta el JSON y reemplaza `data/reflexiones.json` con el archivo exportado. Para publicarlo actualiza también el objeto `window.CONGRESO_REFLEXIONES` de `data/contenido.js` con los mismos datos; este archivo permite abrir el sitio directamente. Importa el JSON para retomarlo en otro navegador; el borrador local tiene prioridad sobre el archivo publicado. Revisa el contenido y las fotografías antes de cualquier publicación.

## Estado

Proyecto en elaboración: Archify validó el resumen de cinco días, pero faltan cotejo visual completo del PDF, revisión individual de todas las imágenes, pruebas funcionales y visuales de la interfaz, y las reflexiones del estudiante. No se ha publicado ni creado ningún commit. Consulta `pruebas/resultados.md` para el detalle.

## Evidencias incorporadas

Ocho capturas personales corresponden a las conferencias virtuales del lunes. La primera se muestra recortada para ocultar el enlace de acceso y el chat; su original permanece en irtuales/ y contiene datos sensibles, por lo que debe excluirse de cualquier publicación. También se conserva una fotografía del material de ingeniería de prompts, con la sesión pendiente de confirmar. Las capturas contienen nombres e imágenes de otras personas y requieren revisión antes de publicarse.

La galería oficial de fotografías de la UTXJ está en https://www.facebook.com/utxj.2002/photos?locale=es_LA. Queda pendiente identificar y descargar las fotografías del congreso.

## Video de PEI

La sección del Proyecto Integrador incluye `assets/video/PEI_Taltech_2026_V3_4K.mp4`, copia sin modificar del video de Taltech, de 3840 × 2160 píxeles y aproximadamente 2:14 de duración. Se carga al solicitar la reproducción. La copia pesa alrededor de 64 MB; debe tenerse en cuenta al publicar o clonar el repositorio.

Los materiales del taller se encuentran en `documentos/taller/`. La presentación de la sesión 1 respalda los temas y el ejemplo de reporte de calificaciones de la sección de aprendizaje. La presentación de la sesión 2 se incluye como referencia y no acredita asistencia.

## Línea de tiempo detallada

El acceso principal abre `archify/congreso-detallado.timeline.html`, generado por Archify a partir de `congreso-detallado.timeline.json` con las 26 actividades y sus horas. El viernes distingue el proyecto PEI confirmado de la programación pendiente de confirmación individual. El resumen anterior de cinco días permanece en `congreso.timeline.html`.
