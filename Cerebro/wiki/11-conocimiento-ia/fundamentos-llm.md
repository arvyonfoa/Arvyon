---
tipo: estudio
area: conocimiento
estado: borrador
confianza: media
resumen: "Bloque 1: qué es un modelo de lenguaje, qué puede y qué no puede hacer, cuánto cuesta y qué pasa con los datos; incluye los conceptos del módulo 1 de «IA Para Todos» y la verificación de sus preguntas abiertas."
fuentes: ["[[2026-11-investigacion-web-cursos-etapa-1]]", "[[2026-11-ia-para-todos-modulo-1]]"]
creado: 2026-11-03
actualizado: 2026-11-30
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

## Por qué lo demanda el cliente
El empresario tiene miedo a equivocarse o a exponer sus datos ([[dolores-y-necesidades]]). Necesita a alguien que le explique, sin tecnicismos, qué puede esperar y qué no.

## Qué aprender
- [ ] **Básico (explicarlo):** tokens, contexto, alucinaciones, sesgos, diferencia entre planes gratuitos, de empresa y de API.
- [ ] **Intermedio (implementarlo):** comparar 3 asistentes en tareas reales del cliente; entender costos por uso y las condiciones de privacidad de cada plan.
- [ ] **Avanzado (diseñarlo y venderlo):** elegir el modelo y el plan por caso de uso y por riesgo; explicar los límites con ejemplos del negocio del cliente.

## Ejercicio práctico
Toma una tarea real de una pyme colombiana (por ejemplo, responder 20 preguntas frecuentes de una clínica). Pruébala en 3 asistentes y documenta calidad, errores, tiempo y costo en una tabla en `wiki/15-analisis/`.

## Recursos (por verificar)
- Apunte de la sesión 1: [[2026-11-30-ia-para-todos-modulo-1]]; ficha y verificación: [[2026-11-ia-para-todos-modulo-1]].
- Detalle verificado el 2026-11-08 en [[guia-etapa-1]]: «IA Para Todos (Español)», Elements of AI y «Cointeligencia».
- Documentación oficial de cada proveedor (políticas de datos de los planes empresariales).
- Cursos introductorios de IA generativa de universidades o de los propios proveedores.
- Stanford AI Index (contexto general).

## Cómo se convierte en producto y contenido
- Módulo: primera hora del taller «IA para tu negocio» ([[paquetes-estandar]], Inicia).
- Video de YouTube: «Qué puede (y qué NO puede) hacer la IA en tu empresa».
- Reel: «3 errores de la IA que te pueden costar un cliente».

## Conexiones
- [[curriculo]]: bloque n.º 1.
- [[prompting-para-empresas]]: el siguiente bloque.
- [[gobernanza-y-regulacion]]: privacidad y riesgos.
- [[herramientas-para-pymes]]: elección de herramientas.
- [[2026-11-ia-para-todos-modulo-1]]: fuente de la sesión 1 y corrección de la cifra de McKinsey.
- [[alfabetizacion-en-ia]]: el curso es parte de la alfabetización en IA.
- [[glosario]]: los términos nuevos, en lenguaje simple.
