---
name: pdf-moderno
description: "Crear PDF modernos y legibles a partir de HTML y CSS con Edge o Chrome en modo headless. Úsala para informes, planes de estudio, propuestas, one-pagers y cualquier entregable que deba verse bien en pantalla y al imprimir. Incluye plantilla, script de render y revisor de páginas."
---

# Skill: PDF moderno

Genera **PDF de calidad editorial** sin depender de LaTeX ni de librerías de PDF: se escribe HTML y CSS, se renderiza con el motor de Edge o Chrome y se revisa el resultado página por página. El PDF sale con texto seleccionable, enlaces y colores exactos.

## 1. Cuándo usarla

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
- El render no necesita internet ni fuentes externas: usa Georgia y Segoe UI, que ya están en Windows.

## 3. Flujo de trabajo

1. **Decide la historia antes del diseño.** Escribe en una frase qué debe entender quien lea el PDF y en qué orden. Después reparte ese orden en páginas.
2. **Copia `plantilla.html`** a `Cerebro/salidas/AAAA-MM-DD-tema.html` y escribe el contenido ahí. No edites la plantilla de la skill.
3. **Renderiza**:
   ```powershell
   .\.agents\skills\pdf-moderno\crear_pdf.ps1 `
     -Html Cerebro\salidas\2026-12-01-plan-de-estudio.html `
     -Pdf  Cerebro\salidas\2026-12-01-plan-de-estudio.pdf
   ```
4. **Revisa** el PDF:
   ```powershell
   python .\.agents\skills\pdf-moderno\revisar_pdf.py `
     Cerebro\salidas\2026-12-01-plan-de-estudio.pdf `
     --png Cerebro\salidas\_vista
   ```
   Abre las imágenes de `_vista/` y comprueba: nada cortado, nada desbordado, jerarquía clara, páginas sin texto. Borra `_vista/` antes de entregar.
5. **Itera** el HTML y vuelve a renderizar. Un PDF bueno suele necesitar 2 o 3 pasadas.

## 4. Reglas de diseño

- **Formato:** A4 vertical (210 × 297 mm). Márgenes de 16–18 mm. Una idea por página.
- **Tipografía:** títulos en Georgia (serif, con carácter); cuerpo y tablas en Segoe UI. Cuerpo de 9,5–10,5 pt; tablas de 8–9 pt; interlineado 1,45–1,6.
- **Paleta:** tres colores y un acento. La plantilla usa verde tinta, papel cálido y ámbar. No más de un acento saturado.
- **Jerarquía:** antetítulo en mayúsculas pequeñas + título grande + entradilla de 2–3 líneas. Los párrafos, cortos.
- **Portada:** fondo sólido, título grande, subtítulo y una línea de datos. Sin fotos de stock.
- **Tablas:** sin bordes verticales; línea fina bajo la cabecera; filas alternas muy suaves; cifras alineadas a la derecha.
- **Tarjetas:** borde de 1 px, fondo crema, radio de 3–5 px. Sirven para bloques, pasos y datos clave.
- **Páginas:** cada `.page` mide 210 × 297 mm y lleva cabecera y pie propios con el número. `page-break-after: always` entre páginas.
- **Nada de scroll:** el PDF es paginado. Si un bloque no cabe, se divide o se mueve; nunca se deja que se corte.
- **Impresión:** `print-color-adjust: exact` para que los fondos salgan; `break-inside: avoid` en tarjetas y tablas.
- **Texto seleccionable:** nada de texto dentro de imágenes. Las imágenes, solo si aportan (capturas, diagramas), a 200–300 ppp.

## 5. Archivos de la skill

| Archivo | Para qué |
|---|---|
| `plantilla.html` | Base con portada, página de contenido, tarjetas, tabla y callout. Copiar y rellenar |
| `crear_pdf.ps1` | Busca Edge/Chrome y renderiza el HTML a PDF con `--print-to-pdf` |
| `revisar_pdf.py` | Cuenta páginas, detecta páginas vacías, mide texto por página y exporta PNG para revisar a ojo |

## 6. Dónde se guarda el resultado

- Los entregables van a **`Cerebro/salidas/`**: el `.html` fuente y el `.pdf`.
- Nombre: `AAAA-MM-DD-tema.pdf` (kebab-case, sin tildes).
- Las vistas temporales de revisión van en `Cerebro/salidas/_vista/` y **no se commitean**.
- Si el PDF se convierte en fuente para la wiki, se guarda además en `raw/informes/` y se ingiere como cualquier fuente.

## 7. Checklist antes de entregar

- [ ] La portada dice qué es, para quién y de qué fecha.
- [ ] Cada página tiene una sola idea y un título claro.
- [ ] No hay texto cortado, solapado ni tablas partidas.
- [ ] Los números cuadran (sesiones, totales, porcentajes).
- [ ] El PDF tiene el número de páginas previsto y ninguna página en blanco.
- [ ] Los enlaces funcionan y el texto se puede seleccionar.
- [ ] Se borró `_vista/` y se commiteó solo el `.html` y el `.pdf`.

## 8. Errores comunes

- **Sale tamaño Carta:** falta `@page { size: A4; margin: 0; }`.
- **Salen fondos blancos:** falta `print-color-adjust: exact` o se imprimió sin `--no-pdf-header-footer`.
- **Se corta una tabla:** la página tiene altura fija; reduce el contenido o pártela en dos páginas.
- **Edge no responde:** suele haber una instancia abierta. El script usa un `--user-data-dir` temporal para evitarlo.
- **El texto se ve distinto:** no cargues fuentes web; usa las del sistema.
