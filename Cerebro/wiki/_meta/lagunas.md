---
tipo: meta
area: transversal
estado: borrador
confianza: media
resumen: "Lista viva de datos que faltan, fuentes por conseguir y afirmaciones por verificar, detectadas en ingestas y revisiones."
fuentes: []
creado: 2026-11-03
actualizado: 2026-12-03
revisar_antes: 2027-02-28
etiquetas: []
---

# Lagunas y datos por verificar

## Cómo se usa
Cada `[!question] Por verificar` de la wiki debería tener aquí su línea. Al resolverla, se tacha y se enlaza la fuente.

## Fuentes originales por conseguir
- [ ] Informe «Colombia AI Pulse» de [[endeavor]] (año, muestra, metodología) → [[adopcion-ia-colombia]]
- [ ] Datos de MinComercio 2023–2024 sobre mipymes → [[mipymes-colombia]]
- [ ] Último corte del RUES por sector (el dato actual es de 2021) → [[mipymes-colombia]]
- [ ] Documento completo del [[conpes-4144]] → [[politica-publica-ia]]

## Datos que faltan
- [ ] Adopción de IA en micro y pequeñas empresas colombianas → [[adopcion-ia-colombia]]
- [ ] Adopción de IA en empresas de la UE y de Polonia (Eurostat) → [[adopcion-ia-europa]]
- [ ] Retención en la fuente sobre pagos al exterior y convenio Polonia–Colombia → [[impuestos-y-facturacion]]
- [ ] Modelo de precios vigente de la API de WhatsApp Business → [[whatsapp-business]]
- [ ] Calendario vigente del Reglamento Europeo de IA → [[reglamento-europeo-de-ia]]
- [ ] Circular o guía vigente de la SIC sobre IA y datos personales → [[proteccion-de-datos]]
- [ ] Precios de los competidores → [[matriz-comparativa]]

## Abiertas en la investigación del 2026-11-08
- [ ] ¿Coursera permite ver gratis «IA Para Todos» y «Google AI Essentials»? ¿Cuánto cuesta el certificado? → [[guia-etapa-1]]
- [ ] ¿Algún curso de Anthropic Academy tiene versión o subtítulos en español? → [[guia-etapa-1]]
- [ ] Texto final del artículo 4 modificado por el Reglamento (UE) 2026/1744 (EUR-Lex) → [[reglamento-europeo-de-ia]]
- [ ] Cobro de Meta por mensajes de WhatsApp en Colombia desde el 2026-10-01 (afirmación de un proveedor) → [[whatsapp-business]]
- [ ] Guías oficiales gratuitas de Microsoft 365 Copilot y de Gemini en Google Workspace → [[herramientas-para-pymes]]

## Abiertas en la investigación del 2026-11-11
- [ ] Comentarios del video de Eric Risco (señales de demanda) → [[2026-10-youtube-eric-risco-software-factory]]
- [ ] ¿Se publicó RSC Factory? No estaba público el 2026-11-11 → [[eric-risco]]
- [ ] Cifras exactas del experimento de OpenAI (número de cambios y tamaño del equipo) en su artículo original → [[evaluacion-video-software-factory]]
- [ ] Que Astra esté «entrenado con refuerzo» para revisar interfaces, como dice el video → [[evaluacion-video-software-factory]]
- [ ] Texto vigente de las condiciones de Anthropic sobre suscripciones en herramientas de terceros → [[pi-coding-agent]]
- [ ] Texto vigente de la política de YouTube sobre contenido no auténtico y contenido sintético → [[contenido-y-marca-personal]]
- [ ] Lista de OWASP para aplicaciones con agentes y «regla de dos» de Meta, en sus documentos originales → [[gobernanza-y-regulacion]]
- [ ] Cifras de METR, DORA, RouteLLM y FrugalGPT en sus documentos originales → [[2026-11-investigacion-web-fabricas-arneses-enrutamiento]]
- [ ] Precios vigentes por modelo y por nivel de razonamiento de los principales proveedores → [[enrutamiento-de-modelos]]

## Abiertas en la migración a OpenCode (2026-11-12)
- [x] ¿Funciona `opencode github install` con la versión 2 de OpenCode? No: el comando no existe en la 2.2.7 (prueba del 2026-11-12) → [[opencode]]
- [x] ¿En qué ruta guarda OpenCode sus datos? Lo muestra `opencode debug paths`; en Linux, `~/.local/share/opencode` → [[opencode]]
- [ ] ¿Admite OpenCode una suscripción personal de Claude, o solo clave de API? → [[opencode]]
- [x] ¿Existe el comando `/init` en la versión 2? Sí → [[2026-11-investigacion-web-opencode]]
- [x] ¿Carga OpenCode la skill `estructura-cerebro` desde `.agents/skills/`? Sí, la lista en la 2.2.7 → [[opencode]]
- [ ] Primera conversación real con OpenCode en el computador del fundador: ¿sigue las reglas, carga la skill por su cuenta y pregunta antes de `git push`? → [[opencode]]

## De la sesión de estudio del 2026-11-30
- [x] ¿La publicidad en línea es la aplicación más lucrativa del aprendizaje supervisado? El curso dice «podría ser» y no da fuente. No se encontró un estudio comparativo; la publicidad digital es enorme y la predicción de clics es central, pero «la más lucrativa» queda como **teoría no comprobada** → [[2026-11-ia-para-todos-modulo-1]]
- [x] ¿Qué evidencia independiente hay sobre el plazo de la IAG? Las encuestas de AI Impacts dan medianas de 2047 (2023, 2.778 investigadores) y 2042 (2024, 1.580), con gran dispersión; no hay consenso ni métrica aceptada. La afirmación de Ng es una **opinión / teoría no comprobada** → [[2026-11-ia-para-todos-modulo-1]]
- [x] Fecha de publicación del curso: 2019-02-28 (original en inglés; anunciado el 2018-11-14). La versión en español ya existía a finales de 2019, pero no se encontró su fecha exacta → [[2026-11-ia-para-todos-modulo-1]]

## De la sesión de estudio del 2026-12-01 (videos 4–6)

- [x] ¿La definición de aprendizaje automático es textual de Arthur Samuel? No: la frase se le atribuye, pero no aparece literalmente en su artículo de 1959; allí dice que un computador puede aprender a jugar mejor a las damas que quien lo programó → [[2026-12-01-ia-para-todos-modulo-1-videos-4-6-verificacion]]
- [x] ¿Cuáles son los cinco pasos de la guía de transformación? *AI Transformation Playbook* (Landing AI, 2018): pilotos, equipo interno, formación amplia, estrategia y comunicación. El video resume tres → [[2026-12-01-ia-para-todos-modulo-1-videos-4-6-verificacion]]
- [x] ¿De quién es «la IA es la nueva electricidad»? Andrew Ng, Stanford Graduate School of Business, 2017 → [[2026-12-01-ia-para-todos-modulo-1-videos-4-6-verificacion]]
- [x] ¿Siguen vigentes los límites de 2019 (informe de 50 páginas, respuesta empática)? No como límites generales: en 2026 hay agentes de investigación y modelos que redactan respuestas empáticas; siguen exigiendo verificación → [[2026-12-01-ia-para-todos-modulo-1-videos-4-6-verificacion]]
- [x] ¿El 15 % de prima por vivienda renovada es un dato? No: es un ejemplo hipotético sin fuente → [[2026-12-01-ia-para-todos-modulo-1-videos-4-6]]
- [ ] No hay un umbral publicado de «cuántos ejemplos hacen falta» para que un modelo funcione; depende de la tarea y de la calidad de las etiquetas → [[fundamentos-llm]]

## De la investigación del 2026-12-03 (fundamentos)

- [ ] Autor, fecha y método del informe «Fundamentos de la inteligencia artificial»: el PDF no trae metadatos ni bibliografía propia → [[2026-12-informe-fundamentos-inteligencia-artificial]]
- [ ] Resultados de ARC-AGI-3 y de los modelos citados (GPT-5.5, GPT-6 Astra, Claude Opus 4.7) en fuentes primarias → [[2026-12-informe-fundamentos-inteligencia-artificial]]
- [ ] Cifras de consumo eléctrico de centros de datos 2023–2030 (IEA, *Key Questions on Energy and AI*, 2026) → [[2026-12-informe-fundamentos-inteligencia-artificial]]
- [ ] Fecha de aplicación del alto riesgo del EU AI Act (el documento dice 2027-12-02) → [[reglamento-europeo-de-ia]]
- [ ] Cifras de adulación mayoritaria (>99 %) y colapso de preferencias en RLHF → [[2026-12-informe-fundamentos-inteligencia-artificial]]
- [ ] Configuración pública de Llama 4 Scout usada para el cálculo de la caché KV → [[2026-12-informe-fundamentos-inteligencia-artificial]]

## Conexiones
- [[agenda-de-investigacion]]: donde se planifican.
- [[preguntas-abiertas]]: las de más impacto.
- [[tablero]]: la vista de páginas con confianza baja.
