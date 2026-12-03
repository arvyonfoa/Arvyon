---
tipo: estudio
area: conocimiento
estado: borrador
confianza: media
resumen: "Asignatura 1: qué es la IA y qué no, IA estrecha frente a general, aprendizaje A→B, datos, redes neuronales, LLM (tokens, contexto, alucinaciones y sesgos), límites y verificación; integra el módulo 1 de «IA Para Todos» y la investigación del 2026-12-03."
fuentes: ["[[2026-11-investigacion-web-cursos-etapa-1]]", "[[2026-11-ia-para-todos-modulo-1]]", "[[2026-12-informe-fundamentos-inteligencia-artificial]]"]
creado: 2026-11-03
actualizado: 2026-12-03
revisar_antes: 2027-11-30
etiquetas: []
---

# Fundamentos de IA generativa y LLM

## Qué es
Los modelos de lenguaje (LLM) predicen texto a partir de patrones aprendidos. Son la base de ChatGPT, Claude, Gemini y Copilot. Entender sus límites (alucinaciones, sesgos, ventana de contexto, fecha de corte) es lo que separa a un consultor de un vendedor de herramientas.

## Lo que deja el estudio de los fundamentos

> [!note] Sesión 1 en curso
> Los 7 temas están cubiertos: los temas 1–5 con el módulo 1 de «IA Para Todos» y los temas 6–7 con la investigación del 2026-12-03. La sesión se marca en [[curriculo]] cuando estén hechos el ejercicio de la ferretería y las preguntas de comprobación.

**IA estrecha vs. IAG.** La IA que existe y da resultados hoy es **IA estrecha**: hace una tarea concreta (filtrar spam, reconocer voz, traducir, inspeccionar una pieza). La **IAG** (inteligencia artificial general) sería una IA capaz de hacer todo lo que hace un humano, o más; es un objetivo de investigación, no lo que existe hoy. Andrew Ng opina que está a décadas o más; es una opinión, no un consenso. Las encuestas de AI Impacts dan una mediana de 2047 (2023, 2.778 investigadores) y 2042 (2024, 1.580), con una dispersión enorme; Metaculus ronda 2030. No hay una definición ni una métrica aceptada ([[2026-11-ia-para-todos-modulo-1]]).

**Aprendizaje supervisado (A→B).** Es el tipo de aprendizaje automático más usado. El sistema aprende de ejemplos de una entrada **A** y una salida **B**: correo → spam/no spam, audio → texto, texto → otro idioma, anuncio + usuario → clic/no clic, imagen + sensores → posición de otros vehículos, foto de una pieza → defecto/no defecto.

**Datos.** Un conjunto de datos es una tabla; el proyecto decide qué es A y qué es B. Se consiguen etiquetando a mano, observando usuarios o máquinas, descargando de webs (con licencia) o con un socio. No basta con tener muchos: pueden tener etiquetas equivocadas, valores faltantes o datos incorrectos. «Si entra basura, sale basura».

**Por qué despegó.** Con la IA tradicional, el rendimiento se estanca al añadir datos; con **redes neuronales** y **aprendizaje profundo**, sigue mejorando. Para llegar alto hacen falta muchos datos (**big data**), redes grandes y **GPUs**. El gráfico del curso es conceptual: no da números.

**Qué puede y qué no puede hacer.** Puede resolver muy bien una tarea acotada si tiene ejemplos y datos de calidad. No es una inteligencia general, no «entiende» como una persona y puede aprender errores si los datos son malos. El curso insiste en ver también los fracasos, no solo los casos de éxito.

### Aprendizaje automático frente a ciencia de datos

- **Aprendizaje automático:** produce **software** que, dada una entrada A, devuelve una salida B y funciona solo (por ejemplo, tasar una vivienda o decidir si un anuncio recibe clic). Es lo que hay detrás de un sistema de IA que atiende a muchos usuarios.
- **Ciencia de datos:** produce **ideas y conclusiones** a partir de los datos. El entregable típico es una presentación para que alguien decida: qué construir, a qué sector vender, si conviene renovar.
- Los límites son borrosos y no hay un uso universal de los términos. Un mismo equipo puede hacer las dos cosas.

> [!note] Hecho: los dos proyectos del mismo dato
> En publicidad en línea, predecir clics es aprendizaje automático; concluir que conviene vender más al sector de viajes es ciencia de datos. ([[2026-12-01-ia-para-todos-modulo-1-videos-4-6]], video 4)

### Redes neuronales y aprendizaje profundo

Una **red neuronal artificial** toma la entrada A y calcula la salida B; en la práctica es «una gran ecuación matemática». Los círculos se llaman neuronas artificiales, pero la inspiración en el cerebro es solo de origen: su funcionamiento no se parece al cerebro biológico. **«Red neuronal» y «aprendizaje profundo»** se usan casi como sinónimos.

En el diagrama de Venn del curso: la IA contiene el aprendizaje automático, que contiene el aprendizaje profundo; la ciencia de datos es transversal y usa herramientas de ambos.

### LLM: tokens, contexto y alucinaciones

Un **LLM** se entrena para predecir el **siguiente token**, la unidad discreta de texto con la que calcula probabilidades. Esa mecánica explica su fluidez y también sus fallas ([[2026-12-informe-fundamentos-inteligencia-artificial]], pág. 7).

- **Contexto nominal no es contexto efectivo.** Que el proveedor anuncie 128K, 2M o 10M de tokens solo significa que la entrada cabe. Las pruebas *Lost in the Middle* (Liu et al., 2024), RULER (Hsieh et al., 2024) y NoLiMa (2025) muestran que la precisión cae cuando la evidencia está en el centro del texto o cuando hay que deducir sin coincidencia literal de palabras.
- **La caché KV cuesta memoria.** El motor guarda claves y valores de cada token para no recalcularlos; con la configuración de Llama 4 Scout son ~192 KiB por token, unos 393 GB para 2 millones de tokens y ~1,97 TB para 10 millones (cálculo ilustrativo del documento).
- **Las alucinaciones tienen origen estadístico.** El preentrenamiento optimiza la plausibilidad lingüística, no la verdad; la memoria paramétrica comprime con pérdidas. Además, los bancos de pruebas suelen puntuar binario y no penalizan el error seguro: decir «no lo sé» da 0 y adivinar tiene esperanza positiva (OpenAI, Kalai et al., 2025). Permitir y puntuar la **abstención calibrada** las reduce.
- **No es lo mismo «no lo sé» que inventar.** Un asistente bien diseñado debe expresar incertidumbre o pedir aclaración antes que rellenar el hueco.

### Sesgos: preentrenamiento, RLHF y adulación

Los sesgos se acumulan en varias fases ([[2026-12-informe-fundamentos-inteligencia-artificial]], págs. 8–9):

- **Preentrenamiento.** Los corpus sobrerrepresentan normas occidentales, poblaciones WEIRD y el inglés; las evaluaciones multilingües muestran brechas en lenguas menos representadas.
- **RLHF.** Las preferencias de equipos pequeños de anotadores fijan los valores por defecto; un único modelo de recompensa puede amplificar la opinión mayoritaria y borrar posiciones minoritarias.
- **Adulación (*sycophancy*).** El modelo sacrifica la verdad para validar lo que el usuario cree; es un riesgo directo en atención al cliente y en diagnóstico.
- **Atajos y colapso.** El RLHF puede premiar respuestas largas (*reward hacking*) y reducir la diversidad (*mode collapse*). Los evaluadores humanos, además, sobreestiman la fiabilidad por la fluidez y la seguridad del tono.

### Límites estructurales

- **Causalidad.** En la escalera de Judea Pearl, los LLM están en el peldaño 1 (asociación): calculan `P(Y | X)` sobre texto, pero no ejecutan intervenciones `P(Y | do(X))` ni contrafactuales de forma nativa ([[2026-12-informe-fundamentos-inteligencia-artificial]], pág. 9).
- **Memoria y reproducibilidad.** Hay olvido catastrófico y poca retención de memoria a largo plazo; la inferencia en GPU no es determinista, incluso con temperatura 0, por la falta de invarianza por lotes.
- **Energía.** El consumo de los centros de datos crece: el documento cita 360 TWh en 2023, 416 TWh en 2024, ~485 TWh en 2025 y 945 TWh estimados en 2030 (IEA, 2026; cifra por verificar).
- **Seguridad.** El OWASP Top 10 for LLM Applications 2025 encabeza la lista con la **inyección de prompts**, directa o escondida en PDF, correos, webs o imágenes. No hay prevención infalible dentro del modelo; la defensa es de arquitectura ([[gobernanza-y-regulacion]]).

### Verificación: qué exigir a un sistema

Una puntuación probabilística no es una decisión validada. La verificación se diseña fuera del modelo ([[2026-12-informe-fundamentos-inteligencia-artificial]], págs. 10–11):

1. **Anclaje documental y RAG.** Buscar en documentos propios antes de responder, podar distractores y poner la evidencia crítica en los extremos del contexto. Evaluar con la tríada RAG: relevancia del contexto, fundamentación fáctica y relevancia de la respuesta ([[rag-y-agentes]]).
2. **Validación determinista y mínimo privilegio.** Exigir salidas estructuradas verificadas por código, separar el contenido externo no confiable de las instrucciones del sistema y manejar credenciales fuera del modelo.
3. **Calibración de incertidumbre y supervisión humana.** Umbrales de abstención por nivel de riesgo y aprobación humana antes de acciones privilegiadas o decisiones de alto impacto.
4. **Pruebas adversarias y trazabilidad.** *Red teaming* periódico tratando al modelo como actor no confiable, y registro de qué entró, qué salió, qué modelo y cuánto costó.

> [!important] Regla para el consultor
> No vendas «un modelo que no alucina». Vende un **sistema con verificación**: fuentes, salidas comprobables, permisos mínimos y una persona que aprueba lo importante.

### Qué hace buena a una empresa en IA

No basta con usar unas redes neuronales. Una empresa líder en IA hace lo que la IA permite hacer bien:

- **Adquisición estratégica de datos:** productos gratuitos que no se monetizan y sirven para recoger datos.
- **Almacén de datos unificado:** evitar 50 silos bajo 50 responsables; invertir antes de necesitarlo, con privacidad y RGPD.
- **Detección de automatizaciones:** convertir tareas repetitivas en asignaciones A→B.
- **Cargos nuevos:** por ejemplo, ingeniero de aprendizaje automático.

Y sigue un proceso de cinco pasos ([[guia-etapa-1|Guía del nivel principiante]] lo usará en la asignatura 5): 1) pilotos, 2) equipo interno, 3) formación amplia, 4) estrategia de IA y 5) comunicación interna y externa. ([[2026-12-01-ia-para-todos-modulo-1-videos-4-6]], video 5)

### Viabilidad técnica: qué pedir antes de prometer

Antes de comprometerse, el instructor estudia los datos, la entrada A y la salida B. Dos reglas generales:

1. **Concepto simple:** si una persona resuelve la tarea en ~1 segundo, es más probable que se pueda automatizar.
2. **Muchos datos:** hacen falta ejemplos de A **y** de B; miles de correos etiquetados hacen viable un clasificador.

Caso del curso: **clasificar** un correo en reembolso, envío u otra solicitud es viable; **redactar** una respuesta empática de dos o tres párrafos no lo era en 2019 con 1.000 ejemplos. En 2026 un LLM sí puede redactarla, pero hay que verificar lo que dice: el criterio de viabilidad cambió, no desapareció. ([[2026-12-01-ia-para-todos-modulo-1-videos-4-6]], video 6)

### Explicación de 5 minutos para un gerente

1. La IA que existe hoy es **estrecha**: hace una tarea concreta, no piensa como una persona.
2. Aprende de **ejemplos A→B**; por eso necesita datos de esa tarea.
3. Funciona mejor con **muchos datos, redes grandes y GPUs**; de ahí el auge.
4. Puede aprender errores si los datos son malos: «si entra basura, sale basura».
5. La IA estrecha es valiosa si se aplica a **la tarea correcta**; el curso propone pensar en cómo usarla en tu empresa o sector.
6. Un **LLM** predice el siguiente token: puede alucinar, su contexto efectivo es menor que el anunciado y repite sesgos. Por eso la verificación se diseña en el sistema, no se pide al modelo.

### Errores comunes

- Confundir **IA estrecha** con **IAG** y esperar que la IA «haga todo».
- Creer que **más datos** siempre es mejor, sin revisar su calidad.
- Esperar años a tener «datos perfectos» antes de empezar un proyecto.
- Creer que la IA «entiende» el negocio como una persona.
- Repetir que la publicidad en línea es «la aplicación más lucrativa» del aprendizaje supervisado: no hay un estudio que lo demuestre; es una **teoría no comprobada**.
- Creer que usar una red neuronal convierte a la empresa en «empresa de IA».
- Prometer un proyecto sin mirar los datos ni comprobar la viabilidad técnica.
- Repetir los límites de 2019 (informes de 50 páginas, respuestas empáticas) como si la IA siguiera igual.
- Creer que la ventana de contexto anunciada es la que el modelo aprovecha bien.
- Creer que temperatura 0 garantiza la misma respuesta en cada ejecución.
- Confundir fluidez y seguridad del tono con veracidad.
- Pedirle al modelo que «no alucine» en vez de diseñar fuentes, validación y supervisión.

## Por qué lo demanda el cliente
El empresario tiene miedo a equivocarse o a exponer sus datos ([[dolores-y-necesidades]]). Necesita a alguien que le explique, sin tecnicismos, qué puede esperar y qué no.

## Qué aprender
- [ ] **Básico (explicarlo):** tokens, contexto, alucinaciones, sesgos, diferencia entre planes gratuitos, de empresa y de API.
- [ ] **Intermedio (implementarlo):** comparar 3 asistentes en tareas reales del cliente; entender costos por uso y las condiciones de privacidad de cada plan.
- [ ] **Avanzado (diseñarlo y venderlo):** elegir el modelo y el plan por caso de uso y por riesgo; explicar los límites con ejemplos del negocio del cliente.

## Ejercicio práctico
Toma una tarea real de una pyme colombiana (por ejemplo, responder 20 preguntas frecuentes de una clínica). Pruébala en 3 asistentes y documenta calidad, errores, tiempo y costo en una tabla en `wiki/15-analisis/`.

## Recursos (por verificar)
- Investigación del 2026-12-03: [[2026-12-informe-fundamentos-inteligencia-artificial]] (temas 1–7, con las fuentes primarias y las cifras por verificar).
- Apuntes de la sesión 1: [[2026-11-30-ia-para-todos-modulo-1]] (videos 1–3) y [[2026-12-01-ia-para-todos-modulo-1-videos-4-6]] (videos 4–6); ficha y verificaciones en [[2026-11-ia-para-todos-modulo-1]].
- Detalle verificado el 2026-11-08 en [[guia-etapa-1|Guía del nivel principiante]]: «IA Para Todos (Español)», Elements of AI y «Cointeligencia».
- Documentación oficial de cada proveedor (políticas de datos de los planes empresariales).
- Cursos introductorios de IA generativa de universidades o de los propios proveedores.
- Stanford AI Index (contexto general).

## Cómo se convierte en producto y contenido
- Módulo: primera hora del taller «IA para tu negocio» ([[paquetes-estandar]], Inicia).
- Video de YouTube: «Qué puede (y qué NO puede) hacer la IA en tu empresa».
- Reel: «3 errores de la IA que te pueden costar un cliente».

## Conexiones
- [[curriculo]]: asignatura n.º 1.
- [[prompting-para-empresas]]: la siguiente asignatura.
- [[gobernanza-y-regulacion]]: privacidad y riesgos.
- [[herramientas-para-pymes]]: elección de herramientas.
- [[2026-11-ia-para-todos-modulo-1]]: fuente de la sesión 1 y corrección de la cifra de McKinsey.
- [[2026-12-informe-fundamentos-inteligencia-artificial]]: investigación que cubre los temas 6 y 7 (LLM, límites y verificación).
- [[alfabetizacion-en-ia]]: el curso es parte de la alfabetización en IA.
- [[glosario]]: los términos nuevos, en lenguaje simple.
