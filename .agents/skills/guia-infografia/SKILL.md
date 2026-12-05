---
name: guia-infografia
description: "Crear guías visuales en HTML con el estilo de infografía de Arvyon: portada en degradado azul, navegación fija, tarjetas, diagramas de pasos, mapas de atención y gráficos SVG. Úsala para one-pagers, guías de estudio, resúmenes visuales y entregables que deban verse como una infografía y no como un documento largo."
---

# Skill: guía visual tipo infografía

Produce una **página HTML autocontenida** con aspecto de infografía editorial: portada en degradado azul marino, navegación fija, secciones numeradas, tarjetas blancas, diagramas y gráficos SVG. Está pensada para entregables que se leen en pantalla y que deben sentirse como un recorrido visual, no como un libro paginado.

## 1. Cuándo usarla

- Guías de estudio, resúmenes de un tema, one-pagers y propuestas.
- Cuando el contenido se explica mejor con flujos, escaleras, comparaciones o mapas visuales.
- Cuando el fundador pida «una infografía», «una guía visual» o «el mismo estilo de la guía de Gemini».
- **No** para documentos paginados que se van a imprimir en A4: usa la skill `pdf-moderno`.
- **No** para la wiki de Obsidian: esto es un entregable de `Cerebro/salidas/`.

## 2. Sistema visual (no improvisar)

La plantilla `plantilla.html` ya contiene todos los tokens y componentes. Copia el archivo y reemplaza el contenido; no reescribas el CSS desde cero.

### Paleta

| Token | Valor | Uso |
|---|---|---|
| `--navy` | `#003566` | Títulos, navegación, texto fuerte |
| `--navy-deep` | `#001D3D` | Fondos de tarjetas del hero |
| `--blue` | `#0077B6` | Enlaces, barras de sección, acentos |
| `--sky` | `#00B4D8` | Diagramas, bordes activos, degradados |
| `--ice` | `#CAF0F8` | Texto sobre azul, fondos suaves |
| `--bg` | `#F4F7FB` | Fondo de la página |
| `--ink` | `#0F172A` | Texto principal |
| `--slate` | `#475569` | Texto secundario |
| `--muted` | `#64748B` | Notas y etiquetas |
| `--line` | `#E2E8F0` | Bordes de tarjetas |
| `--orange` | `#FF9E00` | Acento cálido, alertas |
| `--orange-deep` | `#FF5400` | Riesgos y énfasis |

### Tipografía

- **Inter** para todo el texto: 300–800. Títulos con `letter-spacing` negativo y peso 800.
- **JetBrains Mono** solo para cifras, tokens, tiempos y código.
- Tamaños de referencia: hero `clamp(40px, 6vw, 64px)`; título de sección `clamp(28px, 4vw, 36px)`; cuerpo 16 px; tarjetas 12–14 px; notas 11–12 px.

### Estructura

1. **Nav fija** azul marino con marca, enlaces a las secciones y contador en móvil.
2. **Hero** con degradado `linear-gradient(135deg,#003566,#0077B6 55%,#00B4D8)`, borde inferior naranja de 4 px, patrón de puntos y 4 tarjetas de datos.
3. **Secciones** con barra azul a la izquierda, kicker en mayúsculas y título grande.
4. **Rejilla de 12 columnas** con tarjetas de 4, 5, 6, 7, 8 o 12 columnas.
5. **Cierre** con guión cronometrado, checklist, preguntas desplegables y glosario.
6. **Pie** oscuro con fuentes y versión.

### Medidas y acabado

- Ancho máximo `1280px`, padding lateral `32px` (20 px en móvil).
- Tarjetas: fondo blanco, borde `1px solid var(--line)`, radio `12px`, sombra suave; hover con sombra azulada.
- Secciones: `padding: 72px 0 8px`, `scroll-margin-top: 72px`.
- Nada de Tailwind ni frameworks: CSS propio dentro del HTML.
- Solo se permite una dependencia externa: Google Fonts (Inter y JetBrains Mono). Si no hay internet, el sistema usa `system-ui`.

## 3. Estructura recomendada del contenido

Para una guía de 7 temas, usa este orden:

| Bloque | Qué lleva |
|---|---|
| Hero | Promesa en una frase + 4 datos que resumen el recorrido |
| Sección 01 | Definición y frontera: qué es / qué no es + taxonomía en capas |
| Sección 02 | Comparación o marco graduado + gráfico cualitativo |
| Sección 03 | Proceso de aprendizaje + curva o embudo |
| Sección 04 | Datos: familias, cadena de calidad y riesgos |
| Sección 05 | Arquitectura: flujo de 5 pasos + mapa de atención |
| Sección 06 | LLM: tokens, contexto y límites |
| Sección 07 | Verificación: escalera, riesgos y controles |
| Cierre | Guión de 5 minutos, checklist, 3 preguntas y glosario |

Cada sección debe tener **una idea central**, no un resumen de todo. Si una sección necesita más de 4 tarjetas, probablemente son dos secciones.

## 4. Componentes de la plantilla

Usa las clases existentes. No inventes variantes nuevas si hay una equivalente.

| Componente | Clase | Cuándo usarlo |
|---|---|---|
| Rejilla | `.grid` + `.span-4/5/6/7/8/12` | Distribuir tarjetas |
| Tarjeta | `.card` | Bloque de contenido |
| Cabecera de tarjeta | `.card-head` + `.badge` | Título, subtítulo y etiqueta |
| Comparación | `.compare` + `.compare-yes` / `.compare-no` | Dos opciones contrapuestas |
| Flujo horizontal | `.flow.flow-3` / `.flow-5` | Procesos de 3 o 5 pasos |
| Flujo vertical | `.stack` + `.flow-step` | Pasos con más texto |
| Escalera | `.ladder` + `.rung` | Niveles, grados, madurez |
| Capas anidadas | `.nest.nest-1…4` | Taxonomías (IA → ML → DL → LLM) |
| Mapa de atención | `.heat` + `.heat-legend` | Mostrar pesos entre tokens |
| Tokens | `.tokens` + `.token` | Tokenización |
| Barras de contexto | `.context` + `.context-fill` | Ventana nominal vs. uso efectivo |
| Tabla | `.table-wrap` + `.table` | Comparaciones con muchos criterios |
| Desplegable | `.details` + `.answer` | Preguntas de autoevaluación |
| Callout | `.callout-info` / `.callout-warn` / `.callout-danger` | Idea clave, advertencia, riesgo |
| Métricas | `.metric-box` | Tres cifras o conceptos comparables |
| Controles | `.control-grid` + `.control` | Controles de verificación |
| Guión | `.script` + `.script-step` | Explicación cronometrada |
| Glosario | `.glossary` + `dl/dt/dd` | Términos mínimos |
| Checklist | `.checklist` | Preparación antes de explicar |
| Gráfico | `.chart-wrap` + SVG inline | Curvas, donuts y esquemas |

### Gráficos

- Todos los gráficos son **SVG inline** dentro de `.chart-wrap`; nunca imágenes rasterizadas.
- Usa `role="img"` y `<title>` + `<desc>` para accesibilidad.
- Colores de datos: azul `#0077B6`, cian `#00B4D8`, naranja `#FF9E00` solo para el punto que quieres destacar.
- Añade siempre una nota al pie (`figcaption.chart-note`) que diga si es un esquema o una medición.
- No inventes ejes ni cifras: si es cualitativo, dilo.

## 5. Flujo de trabajo

1. **Decide la historia antes del diseño.** Escribe en una frase qué debe entender la persona y en qué orden. Reparte ese orden en 5–8 secciones.
2. **Reúne el contenido verificado.** Usa la wiki, la investigación y las fuentes. Marca como «ilustrativo» o «esquema» todo lo que no sea una medición.
3. **Copia la plantilla**:
   ```powershell
   Copy-Item .agents\skills\guia-infografia\plantilla.html `
     Cerebro\salidas\AAAA-MM-DD-tema.html
   ```
4. **Reemplaza** el título, la navegación, el hero, las secciones y el pie. Conserva el CSS y el script de scrollspy.
5. **Revisa en el navegador** a 1280 px y a 390 px:
   - Sin scroll horizontal (salvo tablas y mapas de atención, que tienen su propio `overflow-x`).
   - Sin títulos cortados ni tarjetas desbordadas.
   - Anclas de navegación funcionando.
   - Contraste legible y foco visible.
6. **Valida el HTML** con `python -c` o el navegador; comprueba que no haya etiquetas sin cerrar.
7. **Guarda** en `Cerebro/salidas/AAAA-MM-DD-tema.html` y registra en `log.md`.

## 6. Reglas de contenido

- **Nada de cifras sin fuente.** Si es una estimación, escribe «estimación», «orden de magnitud» o «esquema» al lado.
- **Una idea por tarjeta.** Título claro, subtítulo de una línea y desarrollo de 2–4 frases.
- **Lenguaje de principiante.** Explica el término antes de usarlo; evita fórmulas y jerga innecesaria.
- **Ejemplos concretos.** Usa la ferretería ficticia u otro caso cotidiano; evita ejemplos abstractos.
- **Riesgos con control.** Cada riesgo debe tener una forma de detectarlo o mitigarlo.
- **Sin promesas comerciales.** La guía enseña; no vende.
- **Accesibilidad:** contraste AA, `aria-label` en diagramas, `summary` para desplegables y `prefers-reduced-motion`.

## 7. Checklist antes de entregar

- [ ] El hero dice qué es, para quién y cuántas secciones tiene.
- [ ] La navegación funciona y marca la sección activa.
- [ ] Cada sección tiene kicker, título y entradilla.
- [ ] Hay al menos un diagrama visual por cada dos secciones.
- [ ] Los gráficos tienen título, descripción y nota de alcance.
- [ ] No hay scroll horizontal a 390 px (excepto tablas/mapas con overflow propio).
- [ ] Los enlaces del pie y las fuentes están completos.
- [ ] El pie indica versión y fecha.
- [ ] El archivo está en `Cerebro/salidas/` y registrado en `log.md`.

## 8. Archivos de la skill

| Archivo | Para qué |
|---|---|
| `SKILL.md` | Estas instrucciones |
| `plantilla.html` | Página base con el sistema visual y componentes de ejemplo. Copiar y rellenar |

El ejemplo real más completo es `Cerebro/salidas/2026-12-03-guia-visual-fundamentos-ia.html`: úsalo como referencia de estructura y tono, no como plantilla para copiar contenido.
