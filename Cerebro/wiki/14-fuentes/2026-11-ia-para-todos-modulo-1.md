---
tipo: fuente
area: conocimiento
estado: borrador
confianza: media
resumen: "Módulo 1 de «IA Para Todos» (Andrew Ng): IA estrecha vs. IAG, aprendizaje supervisado A→B, datos y por qué despegó el aprendizaje profundo; corrige la cifra de McKinsey y verifica las preguntas abiertas."
fuentes: []
creado: 2026-11-30
actualizado: 2026-11-30
revisar_antes: 2027-11-30
etiquetas: [fase-1, curso, fundamentos]
---

# IA Para Todos · módulo 1: qué es la IA y qué puede hacer

## Ficha

| Campo | Valor |
|---|---|
| Autor / institución | Andrew Ng · DeepLearning.AI, en Coursera |
| Medio | Video (curso) |
| Fecha de publicación | 2019-02-28 (curso original en inglés; anunciado el 2018-11-14). La versión en español ya existía a finales de 2019 (blog de Coursera, 2019-11-21), pero no se encontró su fecha exacta. |
| URL | https://www.coursera.org/learn/ai-for-everyone-es |
| Archivo en raw/ | `[[2026-11-30-ia-para-todos-modulo-1-transcripcion]]` (transcripción) · `[[2026-11-30-ia-para-todos-modulo-1]]` (apunte) · `[[2026-11-30-ia-para-todos-modulo-1-verificacion]]` (verificación) |
| Tipo | curso |
| Idioma | español (traducción del curso en inglés) |
| Fiabilidad (2–5) | 4 para la explicación conceptual del curso · 3 para la cifra de McKinsey, las proyecciones, el plazo de la IAG y las estimaciones de mercado, que son de segunda mano o simulaciones |
| Universo / muestra | Curso introductorio para no técnicos; no es un estudio empírico |

## Resumen en 5 líneas

1. La IA que hoy da resultados es **IA estrecha**, no inteligencia artificial general (IAG).
2. El **aprendizaje supervisado** aprende una asignación de A (entrada) a B (salida) a partir de ejemplos.
3. El auge reciente se explica por **más datos, redes neuronales más grandes y GPUs**.
4. Los datos se obtienen etiquetando, observando comportamientos, descargando o con socios; no basta con tener muchos.
5. La cifra de McKinsey que cita el curso está mal presentada: son **~13 billones de USD acumulados hasta 2030**, no 13 billones por año.

## Ideas clave

1. **Curso no técnico y visión realista.** Andrew Ng quiere ir «más allá del bombo mediático» y explicar qué es la IA, qué puede hacer y qué no. (Video 1)
2. **IA estrecha vs. IAG.** Casi todo el progreso actual es IA estrecha: sistemas que hacen una tarea concreta (altavoz inteligente, vehículo autónomo, búsqueda web, agricultura, fábricas). La IAG sería una IA capaz de hacer todo lo que hace un humano, o más; el instructor dice que está lejos. (Video 1)
3. **La IAG es una opinión, no un dato.** Ng habla de décadas, cientos o miles de años; las encuestas de AI Impacts dan medianas de 2047 (2023) y 2042 (2024), con una dispersión enorme. No hay consenso ni una métrica aceptada. (Video 1; verificación del 2026-11-30)
4. **Aprendizaje supervisado A→B.** Es el tipo de aprendizaje automático más usado: filtro de spam (correo → spam/no spam), voz (audio → texto), traducción (texto → texto), publicidad (anuncio + usuario → clic/no clic), vehículo autónomo (imagen + sensores → posición), inspección visual (foto → defecto/no defecto). (Video 2)
5. **Por qué despegó.** Con la IA tradicional, el rendimiento se estanca al añadir datos; con redes neuronales y aprendizaje profundo, sigue mejorando. Para llegar alto hacen falta muchos datos (big data), redes grandes y GPUs. (Video 2)
6. **Datos.** Un conjunto de datos es una tabla; el proyecto decide qué es A y qué es B. Se consiguen etiquetando a mano, observando usuarios o máquinas, descargando de webs (con licencia) o con un socio. (Video 3)
7. **Dos errores con los datos.** Esperar años a tener «datos perfectos» antes de empezar, y creer que tener muchos datos basta para que un equipo de IA saque valor. (Video 3)
8. **Datos sucios.** Etiquetas equivocadas, valores faltantes y datos incorrectos llevan a «si entra basura, sale basura». Hay datos estructurados (tablas) y no estructurados (imágenes, audio, texto). (Video 3)

## Datos y cifras

| Dato | Valor | Universo y año | Página o minuto |
|---|---|---|---|
| Valor adicional de la IA | ~13 billones de USD **acumulados hasta 2030** | Mundo; simulación de McKinsey Global Institute, 2018 | Video 1 (el curso dice «por año») |
| Crecimiento adicional del PIB | ~1,2 % al año | Mundo; 2018–2030 | McKinsey 2018 (dato de la verificación, no del video) |
| Duración del curso | ~6 h, 4 módulos | Coursera, 2026-11-08 | [[2026-11-investigacion-web-cursos-etapa-1]] |

## Verificación de las preguntas abiertas (2026-11-30)

| Pregunta | Qué se encontró | Conclusión |
|---|---|---|
| ¿La publicidad en línea es la aplicación más lucrativa del aprendizaje supervisado? | No hay un estudio que compare la rentabilidad de todas las aplicaciones. La publicidad digital mueve ~0,57–0,81 billones USD en 2025, según la definición, y la predicción de clics es central en las plataformas (Facebook, 2014). El curso dice «podría ser», no lo afirma como hecho. | **Teoría no comprobada** |
| ¿Qué evidencia hay sobre el plazo de la IAG? | Encuestas de AI Impacts: mediana de 2047 (2023, 2.778 investigadores) y 2042 (2024, 1.580); la automatización de todas las ocupaciones, 2116 y 2098. Metaculus ronda 2030; hay opiniones desde «unos años» hasta «siglos». No hay definición ni métrica aceptada. | **Opinión / teoría no comprobada** |
| ¿Cuándo se publicó el curso? | Blog de Coursera: disponible desde el 2019-02-28; anunciado el 2018-11-14. | **Verificado** (curso original en inglés) |

> [!question] Teoría no comprobada: la publicidad en línea como aplicación más lucrativa
> No se encontró una fuente que compare la rentabilidad de todas las aplicaciones del aprendizaje supervisado. Lo que sí está documentado es que la publicidad digital mueve cientos de miles de millones de dólares al año y que la predicción de clics es una de sus piezas centrales. Por eso la frase se queda como **teoría no comprobada**, no como hecho. (Ver [[2026-11-30-ia-para-todos-modulo-1-verificacion]].)

> [!question] Teoría no comprobada: el plazo de la IAG
> Andrew Ng dice que pueden pasar décadas, cientos o miles de años. Las encuestas de expertos muestran una dispersión enorme: mediana de 2047 (2023) y 2042 (2024); Metaculus ronda 2030; algunos laboratorios hablan de 2027–2030. No hay una definición ni una métrica aceptada, así que el plazo es una **opinión** y queda como **teoría no comprobada**. (Ver [[2026-11-30-ia-para-todos-modulo-1-verificacion]].)

## Qué cambia en la wiki

- [[fundamentos-llm]]: se añaden IA estrecha vs. IAG, aprendizaje supervisado A→B, datos, big data, GPU y una explicación de 5 minutos.
- [[curriculo]]: la sesión 1 queda registrada como apunte listo; el contador sigue en 0/54 hasta hacer el ejercicio y las preguntas.
- [[glosario]]: términos nuevos (IA estrecha, IAG, aprendizaje supervisado, datos estructurados y no estructurados, GPU, etc.).
- [[lagunas]]: las dos preguntas de la sesión quedan resueltas: la publicidad en línea como **teoría no comprobada** y el plazo de la IAG como **opinión / teoría no comprobada**; la fecha del curso se verificó (2019-02-28).
- [[2026-11-30-ia-para-todos-modulo-1]]: apunte completo de la sesión.
- [[2026-11-30-ia-para-todos-modulo-1-verificacion]]: adenda con las fuentes y el detalle de la verificación.

## Contradicciones con la wiki

> [!warning] La cifra de McKinsey: «por año» no es lo que dice el informe
> El video afirma que la IA creará «13 billones de dólares por año antes de 2030». El informe de McKinsey Global Institute (2018) dice que la IA podría aportar **alrededor de 13 billones de USD de actividad económica adicional acumulada hasta 2030** (≈16 % más de PIB acumulado), lo que equivale a **≈1,2 % de crecimiento adicional del PIB al año**. El curso confunde el total acumulado con un flujo anual. Además, es una simulación de 2018, no un hecho. (Verificación: McKinsey, «Notes from the AI frontier: Modeling the impact of AI on the world economy», 2018-09-04. El blog de Coursera del 2019-02-28 también dice «between now and 2030, AI will create an estimated $13 trillion of GDP growth», no «per year».)

## Citas textuales útiles

> «Casi todos los avances que vemos hoy en IA son de inteligencia artificial estrecha.» (Video 1)

> «El tipo de aprendizaje automático más usado es un tipo de IA que aprende de A a B, o asignación de datos de entrada a salida. Se llama aprendizaje supervisado.» (Video 2)

> «Si entra basura, sale basura.» (Video 3)

> «Yo creo que la IAG es un objetivo muy interesante para los investigadores, pero serán necesarios muchos avances tecnológicos antes de llegar a ese nivel, quizá pasen décadas o cientos de años o miles de años.» (Video 1; es una opinión del instructor)

## Preguntas que abre

- [x] ¿La publicidad en línea es realmente la aplicación más lucrativa del aprendizaje supervisado? → **Teoría no comprobada**: no hay un estudio comparativo; la publicidad digital es enorme y la predicción de clics es central, pero «la más lucrativa» no está demostrado. (Ver [[2026-11-30-ia-para-todos-modulo-1-verificacion]].)
- [x] ¿Qué evidencia independiente hay sobre el plazo de la IAG? → **Opinión / teoría no comprobada**: las encuestas de AI Impacts dan medianas de 2047 (2023) y 2042 (2024), con gran dispersión; no hay consenso ni métrica aceptada. (Ver [[2026-11-30-ia-para-todos-modulo-1-verificacion]].)
- [x] ¿La cifra de McKinsey es «por año»? No: el informe dice acumulada hasta 2030 y ≈1,2 % de PIB adicional al año (verificado el 2026-11-30).
- [x] ¿Cuándo se publicó el curso? → 2019-02-28 (curso original en inglés; anunciado el 2018-11-14). La versión en español ya existía a finales de 2019, pero no se encontró su fecha exacta.
- [ ] ¿Qué datos de una pyme colombiana se pueden usar sin violar la Ley 1581? → [[gobernanza-y-regulacion]]

## Conexiones

- [[fundamentos-llm]]: página del bloque 1, donde se integran estos conceptos.
- [[curriculo]]: sesión 1 del tramo 1.
- [[guia-etapa-1]]: guía de la etapa en curso.
- [[2026-11-investigacion-web-cursos-etapa-1]]: catálogo que recomendó el curso.
- [[glosario]]: los términos nuevos, en lenguaje simple.
- [[2026-11-30-ia-para-todos-modulo-1-verificacion]]: adenda con las fuentes y el detalle de la verificación.
- [[lagunas]]: las preguntas resueltas y las que siguen abiertas.
