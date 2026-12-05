---
name: pdf-moderno
description: "Crear PDF modernos y legibles a partir de HTML y CSS con Edge o Chrome en modo headless, con el sistema visual de Arvyon (azul, cian y naranja; Inter y JetBrains Mono). Úsala para informes, planes de estudio, propuestas, one-pagers y cualquier entregable que deba verse bien en pantalla y al imprimir. Incluye plantilla A4, fuentes locales, script de render y revisor de páginas."
---

# Skill: PDF moderno

Genera **PDF de calidad editorial** sin depender de LaTeX ni de librerías de PDF: se escribe HTML y CSS, se renderiza con el motor de Edge o Chrome y se revisa el resultado página por página. El PDF sale con texto seleccionable, enlaces y colores exactos.

> **Regla por defecto (desde 2026-12-05):** todo PDF que pida el fundador se hace con el **sistema visual de Arvyon**: azul marino, azul, cian y naranja; Inter + JetBrains Mono; tarjetas blancas y diagramas. Solo se cambia si él pide explícitamente otro estilo. La referencia canónica es el libro «Fundamentos de IA – Versión mejorada».

## 1. Cuándo usarla

- **Cualquier PDF de Arvyon:** es el estilo por defecto desde el 2026-12-05.
- Informes, planes, propuestas, manuales breves, one-pagers y dossieres.
- Cualquier documento que el fundador vaya a leer en pantalla o imprimir.
- Cuando haga falta una portada, una jerarquía visual clara y tablas legibles.
- **No** para editar un PDF existente ni para extraer texto (para eso, PyMuPDF).

## 2. Requisitos

- **Windows** con Microsoft Edge o Google Chrome instalados. Rutas habituales:
  - `C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe`
  - `C:\Program Files\Google\Chrome\Application\chrome.exe`
- **Python 3** solo para revisar el PDF (`revisar_pdf.py`). Requiere `pymupdf`:
  ```powershell
  python -m pip install pymupdf
  ```
- El render no necesita internet: las fuentes **Inter** y **JetBrains Mono** viajan en `fuentes/` y se cargan con `@font-face`.

## 3. Flujo de trabajo

1. **Decide la historia antes del diseño.** Escribe en una frase qué debe entender quien lea el PDF y en qué orden. Después reparte ese orden en páginas.
2. **Copia la plantilla y su sistema visual:** lleva `plantilla.html`, `estilo-arvyon.css` y la carpeta `fuentes/` a `Cerebro/salidas/AAAA-MM-DD-tema/` y escribe el contenido en el HTML. No edites los archivos originales de la skill.
3. **Renderiza**:
   ```powershell
   .\.agents\skills\pdf-moderno\crear_pdf.ps1 `
     -Html Cerebro\salidas\2026-12-05-informe-ejemplo\informe-ejemplo.html `
     -Pdf  Cerebro\salidas\2026-12-05-informe-ejemplo\informe-ejemplo.pdf
   ```
4. **Revisa** el PDF:
   ```powershell
   python .\.agents\skills\pdf-moderno\revisar_pdf.py `
     Cerebro\salidas\2026-12-05-informe-ejemplo\informe-ejemplo.pdf `
     --png Cerebro\salidas\_vista
   ```
   Abre las imágenes de `_vista/` y comprueba: nada cortado, nada desbordado, jerarquía clara, páginas sin texto. Borra `_vista/` antes de entregar.
5. **Itera** el HTML y vuelve a renderizar. Un PDF bueno suele necesitar 2 o 3 pasadas.

## 4. Sistema visual de Arvyon (por defecto)

Este es el estilo de **todos los PDF de Arvyon** salvo que el fundador pida otro. `estilo-arvyon.css` ya lo implementa; no improvises colores ni tipografías.

- **Formato:** A4 vertical (210 × 297 mm), páginas fijas de 210 × 297 mm con `overflow: hidden`. Márgenes de 15–18 mm. Una idea por página.
- **Paleta:** `--navy #003566`, `--blue #0077B6`, `--sky #00B4D8`, `--ice #CAF0F8`, fondo `#F4F7FB`, tinta `#0F172A`, borde `#E2E8F0`; naranja `#FF9E00` y `#FF5400` como único acento cálido.
- **Tipografía:** Inter (300–800) para todo; JetBrains Mono para cifras, tokens y código. Cuerpo de 9,5–10,5 pt; tablas de 8–9 pt; interlineado 1,45–1,6. Archivos locales en `fuentes/`; nunca un CDN.
- **Jerarquía:** antetítulo en mayúsculas pequeñas + título grande + entradilla de 2–3 líneas. Los párrafos, cortos.
- **Portada:** degradado `linear-gradient(135deg,#003566,#0077B6 55%,#00B4D8)`, patrón de puntos, borde inferior naranja, título grande y subtítulo. Sin fotos de stock.
- **Tablas:** cabecera azul marino, sin bordes verticales, filas alternas muy suaves y cifras alineadas a la derecha.
- **Tarjetas:** fondo blanco, borde `1px solid #E2E8F0`, radio 12 px y sombra suave. Sirven para bloques, pasos y datos clave.
- **Cajas:** `.callout` con barra lateral azul, naranja o roja según el tipo (`key`, `warn`, `danger`, `quote`).
- **Diagramas:** SVG con la paleta azul; nada de imágenes externas ni capturas de stock.
- **Páginas:** cada `.page` mide 210 × 297 mm y lleva cabecera y pie propios con el contador `NN / total`. `page-break-after: always` entre páginas.
- **Nada de scroll:** el PDF es paginado. Si un bloque no cabe, se divide o se mueve; nunca se deja que se corte.
- **Impresión:** `print-color-adjust: exact` para que los fondos salgan; `break-inside: avoid` en tarjetas y tablas.
- **Texto seleccionable:** nada de texto dentro de imágenes. Las imágenes, solo si aportan, a 200–300 ppp.

La referencia canónica es `Cerebro/salidas/2026-12-04-libro-fundamentos-ia-version-mejorada/` (PDF, HTML y `estilo.css`). Para una infografía en pantalla, usa la skill `guia-infografia`.

## 5. Archivos de la skill

| Archivo | Para qué |
|---|---|
| `plantilla.html` | Base A4 de dos páginas con el sistema Arvyon: portada, contenido, tarjetas, callout y tabla. Copiar y rellenar |
| `estilo-arvyon.css` | Sistema visual completo: tokens, fuentes locales, portada, aperturas, tarjetas, callouts, tablas y figuras |
| `fuentes/` | Inter y JetBrains Mono en `.woff2`; copiar junto al CSS |
| `crear_pdf.ps1` | Busca Edge/Chrome y renderiza el HTML a PDF con `--print-to-pdf` |
| `revisar_pdf.py` | Cuenta páginas, detecta páginas vacías, mide texto por página y exporta PNG para revisar a ojo |

## 6. Dónde se guarda el resultado

- Cada entregable va en su carpeta: **`Cerebro/salidas/AAAA-MM-DD-tema/`**, con el `.html`, el `.pdf`, `estilo-arvyon.css` y `fuentes/`.
- Nombre del PDF: `AAAA-MM-DD-tema.pdf` (kebab-case, sin tildes). Ejemplo: `Cerebro/salidas/2026-12-05-informe-ejemplo/informe-ejemplo.pdf`.
- Las vistas temporales de revisión van en `Cerebro/salidas/_vista/` y **no se commitean**.
- Si el PDF se convierte en fuente para la wiki, se guarda además en `raw/informes/` y se ingiere como cualquier fuente.

## 7. Checklist antes de entregar

- [ ] El PDF usa el sistema Arvyon (azul/cian/naranja, Inter y tarjetas) salvo petición contraria.
- [ ] La portada dice qué es, para quién y de qué fecha.
- [ ] Cada página tiene una sola idea y un título claro.
- [ ] No hay texto cortado, solapado ni tablas partidas.
- [ ] Los números cuadran (sesiones, totales, porcentajes).
- [ ] El PDF tiene el número de páginas previsto y ninguna página en blanco.
- [ ] Los enlaces funcionan y el texto se puede seleccionar.
- [ ] `estilo-arvyon.css` y `fuentes/` están junto al HTML y el PDF.
- [ ] Se borró `_vista/` y se commiteó la carpeta del entregable.

## 8. Errores comunes

- **Sale tamaño Carta:** falta `@page { size: A4; margin: 0; }`.
- **Salen fondos blancos:** falta `print-color-adjust: exact` o se imprimió sin `--no-pdf-header-footer`.
- **Se corta una tabla:** la página tiene altura fija; reduce el contenido o pártela en dos páginas.
- **Edge no responde:** suele haber una instancia abierta. El script usa un `--user-data-dir` temporal para evitarlo.
- **El texto se ve distinto:** no cargues fuentes web; usa `fuentes/` y comprueba que la carpeta está junto al CSS.
- **Sale el estilo verde y con Georgia:** quedó una plantilla antigua; usa `plantilla.html` + `estilo-arvyon.css` de esta skill.
