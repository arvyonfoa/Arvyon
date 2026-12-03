---
tipo: fuente
area: conocimiento
estado: borrador
confianza: media
resumen: "Investigación en PDF (14 páginas, 67 referencias) sobre los 7 temas de la asignatura 1: definición de IA, IA estrecha vs. AGI, aprendizaje A→B, datos, redes neuronales y Transformer, LLM (tokens, contexto, alucinaciones y sesgos) y límites y verificación."
fuentes: []
creado: 2026-12-03
actualizado: 2026-12-03
revisar_antes: 2027-06-03
etiquetas: [fase-1, investigacion, fundamentos]
---

# Investigación: Fundamentos de la inteligencia artificial

## Ficha

| Campo | Valor |
|---|---|
| Título | Fundamentos de la inteligencia artificial: arquitectura, datos, capacidades y límites |
| Autor / institución | Sin autor identificado. Documento aportado por el fundador |
| Medio | PDF (14 páginas), exportado de Google Docs |
| Fecha | Sin fecha en el documento; recibido el 2026-12-03 |
| URL | — |
| Archivo en raw/ | `raw/informes/2026-12-03-informe-fundamentos-inteligencia-artificial.pdf` |
| Tipo | investigación / síntesis técnica |
| Idioma | español |
| Fiabilidad (2–5) | 3 — buena síntesis y 67 referencias, pero sin autor, fecha ni método; mezcla fuentes primarias (OpenAI, OWASP, ISO/IEC, EU AI Act, arXiv) con blogs y agregadores, y varias cifras de 2026 no se pudieron verificar en esta sesión |
| Universo / muestra | Revisión bibliográfica de 67 referencias; no es un estudio empírico propio |

## Resumen en 7 líneas

1. La IA se define por **inferir salidas a partir de entradas** para objetivos explícitos o implícitos; no es software determinista ni una mente consciente.
2. Todo lo que existe comercialmente es **IA estrecha**; la AGI y la superinteligencia siguen siendo conceptos teóricos, aunque los modelos fundacionales son más generales que los de 2019.
3. El aprendizaje automático infiere una función **A → B** ajustando parámetros con datos; los paradigmas actuales son no supervisado, supervisado y refuerzo (RLHF).
4. Los datos son la materia prima y el techo de fiabilidad: mayoritariamente no estructurados, con etiquetado programático o humano, y riesgos de contaminación, repetición y colapso del modelo.
5. La arquitectura dominante es el **Transformer**; su autoatención permite el aprendizaje en contexto, pero el cómputo y la memoria crecen con los tokens.
6. Los **LLM** predicen el siguiente token; de ahí su fluidez y sus tres fallas: contexto nominal distinto del efectivo, alucinaciones y sesgos (incluida la adulación).
7. La verificación no se resuelve dentro del modelo: se diseña en la **arquitectura** (RAG, validación determinista, calibración de incertidumbre y supervisión humana).

## Ideas clave por sección

### 1. Qué es la IA y qué no es (págs. 1–2)
- La definición converge entre OCDE (2023), EU AI Act (Reglamento 2024/1689, art. 3.1) e ISO/IEC 22989:2022: un sistema que **infiere** salidas para objetivos dados. La inferencia es el rasgo que la separa del software determinista.
- No hay que confundir **modelo** (artefacto matemático entrenado) con **sistema de IA** (modelo + datos + lógica + interfaces + entorno).
- La IA no es una mente consciente ni tiene metas propias; proyectarle intencionalidad humana es el **sesgo teleológico**.
- Jerarquía estándar: IA ⊃ aprendizaje automático ⊃ aprendizaje profundo; la IA generativa se construye sobre aprendizaje profundo.

### 2. IA estrecha frente a IA general (págs. 2–4)
- Tres categorías: **IA estrecha (ANI)**, **IA general (AGI)** y **superinteligencia (ASI)**. Las dos últimas no existen todavía.
- El marco *Levels of AGI* (Google DeepMind, 2023; ICML 2024) evalúa **generalidad** y **desempeño** en una escala graduada; los modelos de frontera se sitúan en «AGI emergente».
- Las pruebas ARC-AGI-2 y ARC-AGI-3 muestran un perfil **irregular**: los modelos rinden muy bien en patrones estáticos y muy mal en entornos nuevos sin instrucciones. El propio documento advierte que un buen resultado en ARC-AGI-3 no equivale a AGI.
- Los «envoltorios» o *harnesses* pueden multiplicar el resultado de un modelo en una prueba; gran parte del salto es andamiaje externo, no capacidad del modelo.

### 3. Aprendizaje automático de entrada a salida (págs. 4–5)
- **A → B** es el principio operativo: se ajustan parámetros con experiencia estadística en vez de programar reglas.
- Tres paradigmas: **no supervisado** (modela la distribución, como predecir el siguiente token), **supervisado** (pares entrada–etiqueta) y **refuerzo con preferencias humanas (RLHF)**.
- El **doble descenso** y el **grokking** muestran que las curvas de error de los modelos modernos no siguen la estadística clásica.
- Las **leyes de escalado** relacionan pérdida, parámetros y tokens; Chinchilla propuso ~20 tokens por parámetro, pero la industria sobreentrena modelos pequeños para abaratar la inferencia.

### 4. Datos: etiquetado, estructurados y no estructurados (págs. 5–6)
- Datos **estructurados** (esquema validable) frente a **no estructurados** (texto, PDF, imágenes, audio); el 80–90 % del crecimiento de datos sería no estructurado (estimación de IDC citada en el documento).
- **Etiquetado programático** (Snorkel y similares) combina reglas débiles para producir etiquetas sin anotar fila a fila; el **etiquetado humano** se reserva para alineación y preferencias.
- Dos riesgos: **contaminación del corpus** (una réplica del conjunto de evaluación invalida la medición de generalización) y **colapso del modelo** al reentrenar sobre salidas sintéticas; acumular datos reales y sintéticos, o usar un verificador externo, lo evita.

### 5. Redes neuronales y aprendizaje profundo (págs. 6–7)
- El **Transformer** (2017) sustituyó a las CNN y es la base de los modelos actuales; el Vision Transformer lo llevó a imágenes.
- La **autoatención** relaciona cada token con los demás mediante consulta, clave y valor; el coste de entrenamiento se aproxima con `6 × N × D` FLOP.
- **FlashAttention** y **LoRA** reducen memoria y parámetros entrenables sin cambiar la arquitectura.
- No todo es Transformer: **JEPA** (LeCun) propone predecir en espacio latente para capturar causalidad y leyes físicas.

### 6. LLM: tokens, contexto, alucinaciones y sesgos (págs. 7–9)
- Un LLM se entrena para **predecir el siguiente token**; de ahí salen la fluidez y las fallas.
- **Contexto nominal ≠ contexto efectivo.** Anunciar 128K o 2M tokens solo garantiza que la entrada cabe. Las pruebas *Lost in the Middle*, RULER y NoLiMa muestran degradación al crecer la longitud y al colocar la evidencia en el centro (curva en U).
- La **caché KV** explica el coste: con la configuración de Llama 4 Scout, ~192 KiB por token; 2 millones de tokens ≈ 393 GB y 10 millones ≈ 1,97 TB.
- **Alucinaciones.** El preentrenamiento optimiza plausibilidad, no verdad; además, los bancos de pruebas puntúan binario y no penalizan el error seguro, así que adivinar tiene esperanza positiva. Permitir y puntuar la abstención calibrada las reduce.
- **Sesgos.** Los corpus sobrerrepresentan poblaciones WEIRD y el inglés; el RLHF con pocos anotadores amplifica la opinión mayoritaria, produce **adulación** (*sycophancy*), premia respuestas largas (*reward hacking*) y reduce diversidad (*mode collapse*).

### 7. Límites estructurales y verificación (págs. 9–11)
- **Causalidad.** Los LLM están en el peldaño 1 de la escalera de Pearl (asociación); no ejecutan intervenciones ni contrafactuales de forma nativa.
- **Físicos.** Olvido catastrófico, no determinismo en GPU incluso con temperatura 0 y huella energética creciente (el documento cita 360 TWh en 2023 → ~485 TWh en 2025 → 945 TWh estimados en 2030).
- **Seguridad.** El OWASP Top 10 for LLM Applications 2025 encabeza la lista con la **inyección de prompts** (directa e indirecta); no hay prevención infalible dentro del modelo. Siguen divulgación de datos, cadena de suministro, envenenamiento, agencia excesiva, fugas de prompt, embeddings, desinformación y consumo ilimitado.
- **Verificación.** Debe estar en la arquitectura: anclaje documental y RAG con la evidencia en los extremos, validación determinista de salidas, permisos mínimos, calibración de incertidumbre, aprobación humana y *red teaming* con trazabilidad.

## Mapa a los 7 temas de la asignatura 1

| Tema | Qué aporta el documento | Estado |
|---|---|---|
| 1. Qué es la IA y qué no | Definición OCDE/EU AI Act/ISO, diferencia modelo–sistema, sesgo teleológico | Cubierto |
| 2. IA estrecha vs. general | ANI/AGI/ASI, Levels of AGI, ARC-AGI-2 y 3, papel del arnés | Cubierto |
| 3. Aprendizaje automático (A→B) | Tres paradigmas, doble descenso, grokking, leyes de escalado, Chinchilla | Cubierto |
| 4. Datos | Estructurados/no estructurados, etiquetado programático y humano, contaminación y colapso | Cubierto |
| 5. Redes neuronales y deep learning | Transformer, autoatención, FlashAttention, LoRA, JEPA | Cubierto |
| 6. LLM | Tokens, contexto nominal vs. efectivo, caché KV, alucinaciones, sesgos y adulación | Cubierto |
| 7. Límites y verificación | Causalidad, no determinismo, energía, OWASP, RAG, validación, supervisión | Cubierto |

## Datos y cifras (según el documento)

| Dato | Valor | Referencia del documento | Confianza |
|---|---|---|---|
| Crecimiento de datos no estructurados | 80–90 % hacia 2025 | IDC, citado en bibliografía de ML | Media (secundaria) |
| Proporción Chinchilla | ~20 tokens por parámetro | Hoffmann et al., 2022 | Alta |
| GPT-3 | 175.000 M parámetros, 300.000 M tokens (1,7 tokens/parámetro) | Epoch AI, citado | Media |
| Llama 3 70B | 15 billones de tokens (214 tokens/parámetro) | Epoch AI, citado | Media |
| Caché KV de Llama 4 Scout | ~192 KiB por token; 393 GB a 2 M tokens; 1,97 TB a 10 M | Cálculo ilustrativo del documento | Media (cálculo propio) |
| Consumo de centros de datos | 360 TWh (2023) → 416 TWh (2024) → ~485 TWh (2025) → 945 TWh (2030) | IEA, *Key Questions on Energy and AI*, 2026 | Por verificar |
| ARC-AGI-3 | Humanos 100 %; frontera <1 % en marzo de 2026; GPT-5.5 0,43 % y Claude Opus 4.7 0,18 % en mayo | Compilaciones técnicas citadas | Por verificar |
| GPT-6 Astra en ARC-AGI-3 | 62,7 % estándar y 99,9 % con envoltorio propio | Compilaciones técnicas citadas | Por verificar |

## Verificación y calidad

> [!note] Hecho: lo que sí es primario
> Las definiciones de OCDE, EU AI Act e ISO/IEC 22989; el artículo de OpenAI sobre alucinaciones (Kalai et al., 2025); el OWASP Top 10 for LLM Applications 2025; el NIST AI 600-1; la ISO/IEC 42001; Chinchilla (Hoffmann et al., 2022); *Lost in the Middle* (Liu et al., 2024) y RULER (Hsieh et al., 2024). El documento los cita de forma reconocible.

> [!question] Por verificar: cifras y modelos de 2026
> Las cifras de ARC-AGI-3, los resultados de GPT-5.5, GPT-6 Astra y Claude Opus 4.7, el consumo eléctrico de 2025–2030 y la fecha de alto riesgo del EU AI Act (2 de diciembre de 2027) no se pudieron contrastar con una fuente primaria en esta sesión. Se usan como **pistas**, no como datos. Ver [[lagunas]].

> [!warning] Cuidado con la precisión aparente
> El documento tiene 67 referencias, pero varias son blogs, agregadores o páginas comerciales. La calidad de la síntesis es buena; la de cada cifra, desigual. Para una propuesta a un cliente, cita solo las fuentes primarias.

## Contradicciones y matices con la wiki

- **EU AI Act.** El documento dice que el reglamento es aplicable desde el 2026-08-02 y que el alto riesgo llega el 2027-12-02. La página [[reglamento-europeo-de-ia]] ya marca una inconsistencia pendiente de EUR-Lex; no se cambia hasta leer el texto final.
- **Límites de 2019.** El documento confirma que los LLM actuales escriben respuestas empáticas e informes largos, pero siguen alucinando; coincide con [[2026-11-ia-para-todos-modulo-1]] y supera la afirmación del curso.
- **No determinismo.** A temperatura 0 la respuesta puede variar entre ejecuciones; es un matiz importante frente a la idea de que «temperatura 0 = reproducible».
- **Ventana de contexto.** El documento es más pesimista que el marketing: la capacidad nominal no garantiza encontrar ni razonar con la evidencia.

## Citas textuales útiles

> «La inferencia es el rasgo que separa a la IA de la computación tradicional.» (pág. 2, paráfrasis de las directrices de la Comisión Europea)

> «Que un proveedor anuncie ventanas de contexto de 128K, 2M o 10M de tokens solo garantiza que la entrada cabe sin ser rechazada.» (pág. 7)

> «El preentrenamiento optimiza la plausibilidad lingüística y no la veracidad.» (pág. 8, a partir de Kalai et al., 2025)

> «La verificación debe integrarse en la arquitectura del sistema y en la gobernanza organizativa.» (pág. 10)

## Preguntas que abre

- [ ] ¿Cuál es la fecha vigente de aplicación del alto riesgo del EU AI Act tras el Ómnibus Digital? → [[reglamento-europeo-de-ia]]
- [ ] ¿Son reales y reproducibles los resultados de ARC-AGI-3 y de los modelos citados (GPT-5.5, GPT-6 Astra, Claude Opus 4.7)?
- [ ] ¿Qué fuente primaria respalda las cifras de consumo eléctrico de 2025–2030?
- [ ] ¿Cómo se traduce la «abstención calibrada» en una política de uso para una pyme?
- [ ] ¿Qué parte de la verificación puede automatizar un consultor sin programar?

## Conexiones

- [[fundamentos-llm]]: página de la asignatura 1 donde se integran estos temas.
- [[curriculo]]: asignatura 1, temas 1–7.
- [[guia-etapa-1|Guía del nivel principiante]]: guía de las asignaturas 1–4.
- [[rag-y-agentes]]: el anclaje documental y la tríada RAG como verificación.
- [[gobernanza-y-regulacion]]: inyección de prompts, OWASP y supervisión humana.
- [[2026-11-ia-para-todos-modulo-1]]: curso introductorio que cubre los temas 1–5.
- [[lagunas]]: las cifras que quedan por verificar.
- [[glosario]]: tokens, contexto, alucinación y adulación en lenguaje simple.
