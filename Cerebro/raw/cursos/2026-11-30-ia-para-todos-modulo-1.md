# Apunte · «IA Para Todos» (Español), módulo 1

- Curso: IA Para Todos (Español) · DeepLearning.AI / Andrew Ng
- URL: https://www.coursera.org/learn/ai-for-everyone-es
- Módulo: 1 · Qué es la IA y qué puede (y no puede) hacer
- Sesión: 1 de 54 · 2026-11-30
- Fuente: transcripción completa en `raw/transcripciones/2026-11-30-ia-para-todos-modulo-1-transcripcion.md`; ficha en [[2026-11-ia-para-todos-modulo-1]].
- Estado: apunte listo; pendiente el ejercicio de la ferretería y las preguntas de comprobación para marcar la sesión.

## En una frase

La IA que hoy da resultados es **IA estrecha**: sistemas que aprenden de ejemplos (aprendizaje supervisado, A→B) y mejoran cuando hay muchos datos, redes neuronales grandes y GPUs. No son una inteligencia general y no «entienden» como una persona.

## Mapa del módulo

| Video | Tema | Idea central |
|---|---|---|
| 1 | Qué es la IA y panorama del curso | Hay mucho bombo; casi todo el progreso es IA estrecha, no IAG. |
| 2 | Aprendizaje supervisado | Aprende de A (entrada) a B (salida); despegó por datos + redes + GPU. |
| 3 | Datos | Se obtienen etiquetando, observando, descargando o con socios; no basta con tener muchos. |

## Ideas principales

### Video 1 · Qué es la IA y qué no es

1. **Curso no técnico.** La IA está cambiando la forma de trabajar y de vivir. El curso busca ir «más allá del bombo mediático» y dar una visión realista de qué es la IA y qué puede hacer.
2. **La IA ya crea valor, sobre todo en software, pero gran parte del valor futuro estará fuera.** El instructor menciona comercio, viajes, transporte, automóviles, materiales y manufactura. Es una proyección, no un dato medido.
3. **Dos conceptos que se confunden: IA estrecha e IAG.**
   - **IA estrecha (IAE):** se centra en una sola tarea o en un conjunto limitado de tareas. Ejemplos: un altavoz inteligente, un vehículo autónomo, la búsqueda web, aplicaciones para agricultura o fábricas. Si se aplica al problema correcto, puede ser muy valiosa.
   - **IAG (inteligencia artificial general):** una IA que podría hacer todo lo que hace un humano, incluso ser superinteligente. El instructor dice que casi todo el progreso actual es IA estrecha y que en IAG hay «casi nada».
4. **La opinión del instructor sobre la IAG.** Andrew Ng cree que la IAG es un objetivo interesante, pero que faltan muchos avances y que podrían pasar décadas, cientos o miles de años. También dice que el miedo a «robots malvados» viene de confundir el progreso de la IA estrecha con el de la IAG. Es una **opinión**, no un hecho consensuado.
5. **Recorrido del curso.** Semana 1: qué es la IA, qué es el aprendizaje automático, qué son los datos, qué hace una «empresa de IA», qué puede y qué no puede hacer el aprendizaje automático y qué es el aprendizaje profundo. Semana 2: cómo elegir y construir proyectos de IA. Semana 3: cómo llevar la IA a una empresa. Semana 4: sociedad (sesgos, economías en desarrollo y empleo).
6. **Los medios cuentan los éxitos y casi nunca los fracasos.** Para juzgar qué se puede y qué no se debe hacer con IA, hay que ver también los casos en los que falla.

> [!warning] La cifra de McKinsey está mal citada
> El video dice que la IA creará «13 billones de dólares por año antes de 2030». El informe original de McKinsey Global Institute (2018) dice que la IA podría aportar **alrededor de 13 billones de USD de actividad económica adicional acumulada hasta 2030** (≈16 % más de PIB acumulado), lo que equivale a **≈1,2 % de crecimiento adicional del PIB al año**. No son 13 billones cada año. Además, es una **simulación**, no un hecho. ([[2026-11-ia-para-todos-modulo-1]])

### Video 2 · Aprendizaje supervisado: aprender de A a B

1. **El aprendizaje automático (ML) es el motor del auge.** El tipo más usado es el **aprendizaje supervisado**: el sistema aprende una asignación de **A (entrada)** a **B (salida)** a partir de ejemplos.
2. **Ejemplos que sí se entienden:**

| A (entrada) | B (salida) | Aplicación |
|---|---|---|
| Correo electrónico | Basura / no basura (0 o 1) | Filtro de spam |
| Clip de audio | Transcripción de texto | Reconocimiento de voz |
| Texto en un idioma | Texto en otro idioma | Traducción automática |
| Anuncio + datos del usuario | Clic / no clic | Publicidad en línea |
| Imagen + radar u otros sensores | Posición de otros vehículos | Vehículo autónomo |
| Foto de una pieza fabricada | Defecto / no defecto | Inspección visual en manufactura |

3. **A→B parece limitado, pero no lo es si se elige bien el problema.** El instructor insiste en que la clave está en encontrar un escenario apropiado; en ese caso, el valor puede ser enorme.
4. **¿Por qué despegó ahora?** El gráfico del video compara la cantidad de datos (eje horizontal) con el rendimiento (eje vertical):
   - La cantidad de datos creció por Internet y por la digitalización de lo que antes era papel.
   - Con la IA tradicional, el rendimiento mejora al principio y luego se estanca, aunque se añadan más datos.
   - Con **redes neuronales** y **aprendizaje profundo**, el rendimiento sigue mejorando al añadir datos; una red más grande puede aprovechar mejor esos datos.
5. **Para llegar a un rendimiento alto hacen falta dos cosas:** muchos datos (**big data**) y una red neuronal grande. Eso fue posible por ordenadores más rápidos (ley de Moore) y por procesadores especializados, las **GPU**.
6. **El gráfico es conceptual.** No tiene unidades ni dice cuántos datos o cuántas capas hacen falta; sirve para explicar la tendencia, no para hacer cálculos.

### Video 3 · Datos: qué son, de dónde salen y cómo se usan mal

1. **Un conjunto de datos es una tabla.** Ejemplo de casas: una columna con el tamaño y otra con el precio. Las filas son los casos; las columnas, las variables.
2. **El proyecto decide qué es A y qué es B.** En el ejemplo de las casas:
   - A = tamaño; B = precio.
   - A = tamaño + número de dormitorios; B = precio.
   - A = presupuesto disponible; B = tamaño de casa que se puede comprar.
   La elección depende de la pregunta de negocio, no de la tabla.
3. **Ejemplo de clasificación de imágenes.** A = foto; B = «gato» o «no gato». Para que funcione hacen falta muchas fotos etiquetadas (el video habla de cientos de miles), no cuatro.
4. **Formas de conseguir datos:**
   - **Etiquetado manual:** una persona revisa y etiqueta cada ejemplo. Es una forma probada de obtener A y B, pero requiere trabajo.
   - **Observación del comportamiento:** usuarios (por ejemplo, en una tienda en línea: ID, hora, precio ofrecido y si compró o no) o máquinas (ID, temperatura, presión y si falló o no) para mantenimiento preventivo.
   - **Descarga desde sitios web:** hay conjuntos de datos abiertos de imágenes, voz, vehículos o imágenes médicas; hay que respetar licencias y derechos de autor.
   - **Datos de un socio:** por ejemplo, una fábrica que ya registra datos de sus máquinas y los comparte.
5. **Error común 1: esperar a tener «el conjunto de datos perfecto».** El instructor recomienda mostrar los datos a un equipo de IA cuanto antes, porque ese equipo puede decir qué datos recoger y con qué frecuencia (por ejemplo, cada minuto en vez de cada diez).
6. **Error común 2: creer que «tener muchos datos» basta.** No siempre. Antes de invertir en adquirir más datos, conviene que un equipo de IA los revise. El video cuenta el caso extremo de una empresa que compró una cadena de medicina por sus datos y, años después, seguía sin saber cómo sacarles valor.
7. **Los datos son enrevesados.** Puede haber etiquetas equivocadas, valores faltantes o datos incorrectos (una casa que aparece a 1 USD). «Si entra basura, sale basura»: con datos malos, la IA aprende cosas erróneas.
8. **Dos tipos de datos:**
   - **No estructurados:** imágenes, audio y texto. Son fáciles de interpretar para un humano, pero requieren técnicas específicas.
   - **Estructurados:** datos en tablas, como una hoja de cálculo.
   Las técnicas de IA funcionan con ambos, pero no son idénticas.
9. **Cierre.** Los datos importan, pero no hay que sobreinvertir en infraestructura esperando que «ya servirán»; hay que comprobar que sirven para las aplicaciones que se quieren construir.

## Verificación de afirmaciones

| Afirmación del curso | Qué dice | Verificación | Estado |
|---|---|---|---|
| McKinsey: 13 billones de USD «por año antes de 2030» | Valor adicional anual | McKinsey (2018): ~13 billones **acumulados hasta 2030**; ≈1,2 % de PIB adicional al año | **Corregido**: el curso añade «por año» |
| La IAG está a décadas, siglos o milenios | Opinión de Andrew Ng | No hay consenso; es una opinión, no un dato | **Opinión** |
| La publicidad en línea es la forma más lucrativa del aprendizaje supervisado | «Podría ser» | El curso no da una fuente ni una cifra | **Por verificar** |
| El aprendizaje profundo despegó por datos + redes + GPU | Explicación cualitativa | El curso no cita una fuente; se presenta como explicación | **Explicación** |
| La IA ya crea valor en software y gran parte del futuro estará fuera del software | Proyección | El informe de McKinsey proyecta impacto en varios sectores; es una simulación | **Estimación** |

> [!tip] Supuesto: la IAG está lejos
> La afirmación de Andrew Ng es una opinión. Para convertirla en un dato habría que definir qué se considera IAG y cómo se mide el progreso; no hay una métrica aceptada. Por ahora se usa como **supuesto de trabajo**, no como hecho.

> [!question] Por verificar: publicidad en línea
> El video dice que la publicidad en línea «podría ser» la aplicación más lucrativa del aprendizaje supervisado, pero no da una fuente. Queda anotado en [[lagunas]] para buscar datos de ingresos publicitarios y compararlos con otras aplicaciones.

## Terminología del módulo

| Término | Significado en este módulo | Video |
|---|---|---|
| **IA estrecha** (IAE; en inglés, ANI) | IA que se centra en una sola tarea o en un conjunto limitado de tareas; es casi todo el progreso actual. | 1 |
| **IAG** (inteligencia artificial general; en inglés, AGI) | IA hipotética que podría hacer todo lo que hace un humano, o más; objetivo de investigación, no lo que existe hoy. | 1 |
| **Aprendizaje automático** (machine learning) | Herramienta de IA que aprende patrones a partir de datos en lugar de recibir reglas programadas a mano. | 2 |
| **Aprendizaje supervisado** | Tipo de aprendizaje automático que aprende de pares A→B (entrada→salida) con ejemplos. | 2 |
| **A→B** | Asignación de una entrada A a una salida B; es la forma en que se plantea el aprendizaje supervisado. | 2 |
| **Conjunto de datos** (dataset) | Tabla o colección de ejemplos; las filas son casos y las columnas son variables. | 3 |
| **Etiquetado manual** | Una persona asigna la salida B a cada ejemplo (por ejemplo, «gato» o «no gato»). | 3 |
| **Datos estructurados** | Datos organizados en tablas, como una hoja de cálculo. | 3 |
| **Datos no estructurados** | Imágenes, audio y texto; no vienen en una tabla. | 3 |
| **Big data** (macrodatos) | Muchos datos; el curso lo usa para explicar por qué el rendimiento mejora con más ejemplos. | 2 |
| **Red neuronal** | Modelo de IA inspirado en neuronas; con muchas capas se habla de aprendizaje profundo. | 2 |
| **Aprendizaje profundo** (deep learning) | Redes neuronales grandes; impulsó el auge reciente de la IA. | 1 y 2 |
| **GPU** (unidad de procesamiento gráfico) | Procesador especializado que permite entrenar redes neuronales grandes más rápido. | 2 |
| **Inspección visual** | Usar una foto de una pieza para detectar defectos en manufactura. | 2 |
| **Mantenimiento preventivo** | Predecir si una máquina va a fallar para revisarla antes de que se dañe. | 3 |
| **«Si entra basura, sale basura»** | Si los datos son malos, el modelo aprende errores. | 3 |

## Lo que queda claro y lo que no

**Claro:**
- La IA que existe hoy es estrecha; la IAG es otra cosa.
- El aprendizaje supervisado aprende de ejemplos A→B.
- Los datos son la materia prima; se consiguen de varias formas y pueden estar sucios.
- El auge reciente se explica por más datos, redes más grandes y GPUs.

**No claro o pendiente:**
- La cifra de McKinsey: el curso la presenta como «por año»; el informe original dice «acumulada hasta 2030». Se corrige en este apunte.
- La frase «la publicidad en línea es la forma más lucrativa»: no tiene fuente en el curso.
- El plazo de la IAG: es una opinión de Andrew Ng, no un consenso.
- El gráfico de rendimiento vs. datos: es conceptual y no da números.
- El curso usa «IAE» para la IA estrecha; en español también se usa «IA estrecha» y en inglés «ANI». Son sinónimos.

## Ejercicio pendiente (para cerrar la sesión)

Piensa en una **ferretería ficticia en Bogotá** y escribe:

1. **3 tareas** donde la IA sí ayudaría (por ejemplo: responder preguntas frecuentes, resumir correos, redactar cotizaciones).
2. **2 tareas** donde NO conviene usarla (por ejemplo: decidir un precio sin revisar costos, aprobar un crédito).
3. Para cada una, una frase de **por qué**.

## Preguntas de comprobación

1. ¿Qué diferencia hay entre IA estrecha e IAG? ¿Cuál es la que existe hoy?
2. ¿Qué es el aprendizaje supervisado y qué dos cosas necesita para funcionar bien?
3. ¿Por qué «tener muchos datos» no garantiza que un proyecto de IA funcione? Da un ejemplo del video.

## Conexiones

- [[fundamentos-llm]]: página del bloque 1, donde se integran estos conceptos.
- [[curriculo]]: sesión 1 del tramo 1.
- [[guia-etapa-1]]: guía de la etapa en curso.
- [[2026-11-ia-para-todos-modulo-1]]: ficha de la fuente y verificación de la cifra de McKinsey.
- [[alfabetizacion-en-ia]]: el curso es parte de la alfabetización en IA.
- [[glosario]]: los términos nuevos, en lenguaje simple.
