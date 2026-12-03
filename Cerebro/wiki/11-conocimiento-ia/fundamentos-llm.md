---
tipo: estudio
area: conocimiento
estado: borrador
confianza: media
resumen: "Bloque 1: qué es un modelo de lenguaje, qué puede y qué no puede hacer, cuánto cuesta y qué pasa con los datos; incluye los conceptos del módulo 1 de «IA Para Todos» (aprendizaje automático frente a ciencia de datos, empresas de IA y viabilidad técnica) y la verificación de sus preguntas abiertas."
fuentes: ["[[2026-11-investigacion-web-cursos-etapa-1]]", "[[2026-11-ia-para-todos-modulo-1]]"]
creado: 2026-11-03
actualizado: 2026-12-01
revisar_antes: 2027-11-30
etiquetas: []
---

# Fundamentos de IA generativa y LLM

## Qué es
Los modelos de lenguaje (LLM) predicen texto a partir de patrones aprendidos. Son la base de ChatGPT, Claude, Gemini y Copilot. Entender sus límites (alucinaciones, sesgos, ventana de contexto, fecha de corte) es lo que separa a un consultor de un vendedor de herramientas.

## Lo que dejó la sesión 1 (módulo 1 de «IA Para Todos»)

> [!note] Sesión 1 en curso
> El contenido del módulo 1 está resumido aquí. La sesión se marca en [[curriculo]] cuando estén hechos el ejercicio de la ferretería y las preguntas de comprobación.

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

### Errores comunes

- Confundir **IA estrecha** con **IAG** y esperar que la IA «haga todo».
- Creer que **más datos** siempre es mejor, sin revisar su calidad.
- Esperar años a tener «datos perfectos» antes de empezar un proyecto.
- Creer que la IA «entiende» el negocio como una persona.
- Repetir que la publicidad en línea es «la aplicación más lucrativa» del aprendizaje supervisado: no hay un estudio que lo demuestre; es una **teoría no comprobada**.
- Creer que usar una red neuronal convierte a la empresa en «empresa de IA».
- Prometer un proyecto sin mirar los datos ni comprobar la viabilidad técnica.
- Repetir los límites de 2019 (informes de 50 páginas, respuestas empáticas) como si la IA siguiera igual.

## Por qué lo demanda el cliente
El empresario tiene miedo a equivocarse o a exponer sus datos ([[dolores-y-necesidades]]). Necesita a alguien que le explique, sin tecnicismos, qué puede esperar y qué no.

## Qué aprender
- [ ] **Básico (explicarlo):** tokens, contexto, alucinaciones, sesgos, diferencia entre planes gratuitos, de empresa y de API.
- [ ] **Intermedio (implementarlo):** comparar 3 asistentes en tareas reales del cliente; entender costos por uso y las condiciones de privacidad de cada plan.
- [ ] **Avanzado (diseñarlo y venderlo):** elegir el modelo y el plan por caso de uso y por riesgo; explicar los límites con ejemplos del negocio del cliente.

## Ejercicio práctico
Toma una tarea real de una pyme colombiana (por ejemplo, responder 20 preguntas frecuentes de una clínica). Pruébala en 3 asistentes y documenta calidad, errores, tiempo y costo en una tabla en `wiki/15-analisis/`.

## Recursos (por verificar)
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
- [[alfabetizacion-en-ia]]: el curso es parte de la alfabetización en IA.
- [[glosario]]: los términos nuevos, en lenguaje simple.
