# Escenarios B2 – EcoTráfico-IoT

Los dos primeros escenarios son ejemplos completos. Los demás se dejan como guías para que el estudiante los complete y los ajuste con trazabilidad.

## UC-01 – Consultar condiciones integradas de una intersección

- **Actor principal:** Analista de movilidad/ambiente. Actor secundario: operador del centro de control.
- **Objetivo:** consultar información ambiental y vehicular integrada para una intersección y periodo.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma disponible; registros existentes para la zona/periodo; actor autorizado conforme a política pendiente.
- **Disparador:** el analista necesita revisar condiciones de una intersección.
- **Flujo principal:**
  1. El actor selecciona intersección/zona y periodo.
  2. El SoI valida los parámetros.
  3. El SoI recupera registros disponibles de las variables observadas.
  4. El SoI organiza la información temporal y espacialmente.
  5. El SoI presenta valores, unidades, marcas temporales y disponibilidad.
  6. El actor revisa los resultados.
- **Alternativas:** si hay datos parciales, se presentan con indicación explícita de vacíos; si falta periodo, se solicita o aplica uno acordado.
- **Excepciones:** zona fuera del ámbito; ausencia de registros; fallo temporal de consulta.
- **Postcondición:** información disponible presentada sin alterar mediciones ni inventar datos.
- **Necesidad:** NEED-01.
- **Flujos:** FL-01 y FL-03 (ver catálogo).
- **MoE:** MOE-02, MOE-04 y MOE-05, según se concreten.
- **Criterios de aceptación:** consulta identifica zona y periodo; presenta variable/unidad/tiempo; diferencia dato ausente de dato medido.

## UC-02 – Gestionar alerta por superación de umbral ambiental

- **Actor principal:** Operador del centro de control.
- **Objetivo:** recibir y consultar alerta local cuando una medición válida supera un umbral ambiental definido.
- **Sujeto:** EcoTráfico-IoT.
- **Precondiciones:** plataforma operativa; mediciones recibidas; umbrales configurados. Umbrales dados: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150.
- **Disparador:** medición válida supera uno de los umbrales.
- **Flujo principal:**
  1. El SoI recibe medición, unidad, tiempo y referencia espacial.
  2. Verifica la validez según reglas que deben precisarse.
  3. Compara con el umbral aplicable.
  4. Genera alerta local.
  5. Registra variable, valor, umbral, ubicación y tiempo.
  6. Comunica la alerta al operador.
  7. El operador consulta el detalle.
- **Alternativas:** si no supera umbral, no se genera esta alerta; si internet está caído, la alerta local no depende de internet y los datos pendientes se conservan.
- **Excepciones:** medición inválida; fallo del canal de comunicación al operador (mecanismo alternativo por definir).
- **Postcondición:** alerta local generada en menos de 500 ms y evento consultable.
- **Necesidad:** NEED-02.
- **Flujos:** FL-01 y FL-02.
- **MoE:** MOE-01.
- **Criterios de aceptación:** alerta asociada a medición válida, identifica variable/valor/unidad/ubicación/hora y cumple <500 ms.
- **Precaución:** esto no equivale a la condición crítica compuesta por congestión alta y mala calidad del aire; la definición de mala calidad del aire está pendiente.

## UC-03 – Consultar históricos y tendencias
Actor sugerido: Analista. Desarrollar selección de zona/periodo, comparación temporal, datos faltantes, resultados y excepciones. Vincular NEED-03, FL-03 y MoE pertinentes.

- **Actor principal:** Analista de movilidad/ambiente.
- **Actores secundarios:** Operador/Gerencia con autorización de consulta.
- **Objetivo:** Consultar y comparar registros históricos para identificar tendencias por zona, variable y periodo.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Existen datos históricos o metadatos de ausencia; el actor tiene autorización; la zona y periodo consultados están dentro del alcance definido.
- **Disparador:** El analista requiere analizar tendencias o comparar periodos/zonas.
- **Flujo principal:**
  1. El actor selecciona zona(s), periodo, variables y criterio de comparación.
  2. El SoI valida los parámetros y permisos de consulta.
  3. El SoI recupera registros históricos y metadatos de calidad/disponibilidad.
  4. El SoI organiza la información por serie temporal, zona y variable.
  5. El SoI presenta resultados, indicando vacíos, datos inválidos o atrasados.
  6. El actor interpreta tendencias y exporta/consulta el resultado según capacidades autorizadas.
- **Flujos alternativos:**
  - A1. Si solo hay datos parciales, el SoI muestra la información disponible y marca intervalos faltantes.
  - A2. Si el actor compara múltiples zonas, el SoI presenta resultados con la misma referencia temporal/escala de comparación.
- **Excepciones:**
  - E1. No existen datos para el periodo: el SoI informa ausencia y no genera tendencia ficticia.
  - E2. Parámetros inválidos (periodo inconsistente, zona no definida): el SoI solicita corrección.
  - E3. Datos con calidad insuficiente: el SoI advierte la limitación y permite consulta con etiqueta de calidad.
- **Postcondiciones:** El analista obtiene información histórica trazable con su estado de calidad; no se alteran registros originales.
- **Necesidades B1 relacionadas:** NEED-03, NEED-07.
- **Flujos B3 relacionados:** FL-03, FL-04.
- **MoE B4 relacionadas:** MOE-04, MOE-05, MOE-06.
- **Supuestos/asuntos por validar:** ASV-03, ASV-05, ASV-07.
- **Criterios de aceptación:** La consulta permite filtrar por zona/periodo/variable; los resultados distinguen datos válidos, faltantes o inválidos; se conserva referencia temporal.

## UC-04 – Consultar información pública
Actor sugerido: Ciudadano/conductor. Definir qué información sería pública, nivel de agregación, oportunidad y restricciones de privacidad/seguridad. La política está pendiente; no asumir publicación irrestricta. Vincular NEED-04 y FL-05.

- **Actor principal:** Ciudadano/conductor.
- **Actores secundarios:** Gerencia/autoridad comunicadora (define política).
- **Objetivo:** Acceder a información pública, comprensible y pertinente sobre condiciones ambientales y de tránsito.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Existe política de publicación definida; la información pública disponible está actualizada o tiene estado conocido; el acceso público está habilitado.
- **Disparador:** El ciudadano/conductor desea conocer las condiciones del entorno vial.
- **Flujo principal:**
  1. El actor solicita información pública de una zona o intersección permitida.
  2. El SoI verifica que la solicitud corresponde a información publicable.
  3. El SoI recupera la información vigente y su estado de actualización.
  4. El SoI presenta la información en forma comprensible, con zona, hora y estado.
  5. El actor consulta la información y, si aplica, alertas públicas pertinentes.
- **Flujos alternativos:**
  - A1. Si la información está desactualizada, el SoI muestra la última actualización disponible y el estado “desactualizada/no disponible”.
  - A2. Si la política limita detalle, el SoI muestra información agregada/autorizada.
- **Excepciones:**
  - E1. Información no publicable por política: el SoI deniega la visualización y muestra mensaje de acceso no disponible.
  - E2. No hay datos vigentes: el SoI informa indisponibilidad sin mostrar valores antiguos como actuales.
- **Postcondiciones:** El actor recibe solo información pública autorizada y con estado de vigencia claro.
- **Necesidades B1 relacionadas:** NEED-04.
- **Flujos B3 relacionadas:** FL-05.
- **MoE B4 relacionadas:** MOE-02, MOE-05.
- **Supuestos/asuntos por validar:** ASV-04; nivel de agregación; canales de publicación.
- **Criterios de aceptación:** La información presentada es comprensible, incluye zona/hora/estado; no expone datos restringidos; distingue dato vigente de no disponible.

## UC-05 – Gestionar continuidad y sincronización
Actor sugerido: Personal técnico. Considerar pérdida/restablecimiento de internet, almacenamiento temporal y sincronización. Precisar el significado de “50 lecturas” como asunto por validar. Vincular FL-06, FL-07 y MOE-03.

- **Actor principal:** Personal técnico de operación y mantenimiento.
- **Actores secundarios:** Infraestructura de conectividad (entidad externa).
- **Objetivo:** Verificar que la plataforma conserve datos durante pérdida de conectividad y los sincronice al restablecerla.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Plataforma en operación; existe conectividad previamente o evento de interrupción detectado; reglas de retención/sincronización definidas o pendientes de precisión.
- **Disparador:** Se detecta pérdida de conectividad o se restablece la conexión.
- **Flujo principal:**
  1. El SoI detecta la interrupción de conectividad con la infraestructura externa.
  2. El SoI continúa registrando localmente la información generada, conservando al menos las últimas 50 lecturas (unidad exacta pendiente, ASV-02).
  3. El SoI marca los registros pendientes de sincronización.
  4. Al restablecerse la conectividad, el SoI inicia la sincronización de registros pendientes.
  5. El SoI confirma registros sincronizados e informa el resultado al personal técnico.
  6. El personal técnico consulta el estado de continuidad y sincronización.
- **Flujos alternativos:**
  - A1. Si la interrupción persiste, el SoI mantiene la conservación local dentro del límite definido y registra el estado de riesgo de pérdida.
  - A2. Si solo una parte se sincroniza, el SoI reporta registros pendientes, sincronizados y fallidos.
- **Excepciones:**
  - E1. Falla de sincronización tras restablecer conexión: el SoI conserva registros pendientes y reporta el error.
  - E2. Se excede la capacidad local de retención: el SoI registra el evento y aplica la política definida; la política está pendiente si no existe.
- **Postcondiciones:** Queda evidencia del estado de conservación y sincronización; los registros sincronizados mantienen referencia temporal.
- **Necesidades B1 relacionadas:** NEED-05, NEED-08.
- **Flujos B3 relacionados:** FL-06, FL-07, FL-08.
- **MoE B4 relacionadas:** MOE-03, MOE-04, MOE-06.
- **Supuestos/asuntos por validar:** ASV-02, ASV-06.
- **Criterios de aceptación:** Durante la interrupción se conservan al menos 50 lecturas; al recuperar conectividad se intenta sincronización; el estado final distingue pendiente/sincronizado/fallido.

## UC-06 – Revisar calidad y estado de la información
Actor sugerido: Administrador autorizado. Definir cómo se identifican registros incompletos, inválidos o atrasados, sin introducir una arquitectura interna. Vincular NEED-05, FL-07 y MOE-04.

- **Actor principal:** Administrador autorizado.
- **Actores secundarios:** Personal técnico; analista.
- **Objetivo:** Identificar registros válidos, incompletos, inválidos, atrasados o no disponibles para evitar interpretaciones erróneas.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Existen registros o metadatos de recepción; reglas de calidad definidas o pendientes; el actor está autorizado.
- **Disparador:** El administrador solicita revisar la calidad/estado de la información de una zona o periodo.
- **Flujo principal:**
  1. El actor selecciona zona, periodo y tipo de revisión.
  2. El SoI recupera registros y metadatos asociados.
  3. El SoI clasifica la información según estado: válida, incompleta, inválida, atrasada o no disponible (reglas ASV-05).
  4. El SoI presenta un resumen con conteos, ejemplos y referencias temporales/espaciales.
  5. El actor revisa el resultado y determina si se requiere acción operativa o validación adicional.
- **Flujos alternativos:**
  - A1. Si no hay reglas completas de calidad, el SoI aplica las reglas disponibles y marca el resultado como “clasificación parcial pendiente de validación”.
  - A2. Si se detectan datos atrasados por sincronización, el SoI los distingue de datos inválidos.
- **Excepciones:**
  - E1. No hay metadatos suficientes para clasificar: el SoI marca el registro como “estado indeterminado”.
  - E2. Falla de consulta: el SoI informa el error y no presenta conclusiones parciales como definitivas.
- **Postcondiciones:** Queda disponible un reporte/consulta del estado de calidad sin modificar los datos originales.
- **Necesidades B1 relacionadas:** NEED-06, NEED-01.
- **Flujos B3 relacionados:** FL-03, FL-07.
- **MoE B4 relacionadas:** MOE-04, MOE-06.
- **Supuestos/asuntos por validar:** ASV-05, ASV-06.
- **Criterios de aceptación:** El resultado distingue al menos datos válidos, faltantes/no disponibles e inválidos o indeterminados; incluye zona/periodo; no altera mediciones originales.

## UC-08 – Gestionar condición crítica por congestión y calidad del aire
- **Actor principal:** Operador del centro de control.
- **Actores secundarios:** Gerencia de Movilidad y Gestión Ambiental.
- **Objetivo:** Identificar y consultar una condición crítica cuando se presenta congestión alta y se cumple el criterio ambiental aplicable.
- **Sujeto (SoI):** EcoTráfico-IoT.
- **Precondiciones:** Plataforma operativa; se reciben datos de flujo vehicular y calidad del aire; umbrales/reglas configurados. Flujo > 25 veh/min = congestión alta. Criterio de “mala calidad del aire” pendiente (ASV-01).
- **Disparador:** El SoI detecta congestión alta y el criterio ambiental aplicable indica mala calidad del aire.
- **Flujo principal:**
  1. El SoI recibe datos de flujo vehicular y calidad del aire con tiempo y ubicación.
  2. El SoI determina congestión alta cuando flujo > 25 veh/min.
  3. El SoI evalúa la calidad del aire según el criterio operacional definido (pendiente ASV-01).
  4. Si ambas condiciones coinciden en la misma zona/ventana temporal definida, el SoI identifica una condición crítica.
  5. El SoI registra el evento con valores, umbrales/criterios, ubicación y tiempo.
  6. El SoI presenta la condición crítica al operador/gerencia para consulta y seguimiento.
- **Flujos alternativos:**
  - A1. Si hay congestión alta pero no se cumple el criterio ambiental, el SoI registra congestión sin clasificar como condición crítica compuesta.
  - A2. Si falta el criterio ambiental validado, el SoI marca el evento como “condición crítica potencial pendiente de confirmación”.
- **Excepciones:**
  - E1. Datos insuficientes o inválidos: el SoI no confirma la condición crítica y registra la incertidumbre.
  - E2. Ventanas temporales no alineadas: el SoI no confirma coincidencia hasta contar con regla de correlación temporal validada.
- **Postcondiciones:** La condición crítica confirmada o potencial queda registrada con trazabilidad y estado de validación.
- **Necesidades B1 relacionadas:** NEED-02, NEED-07.
- **Flujos B3 relacionados:** FL-01, FL-02, FL-03.
- **MoE B4 relacionadas:** MOE-01, MOE-04, MOE-05.
- **Supuestos/asuntos por validar:** ASV-01, ASV-05, ASV-07.
- **Criterios de aceptación:** El evento identifica congestión alta con flujo > 25 veh/min; no afirma mala calidad del aire sin criterio validado; registra zona, tiempo y estado de confirmación.

## Plantilla obligatoria para escenarios pendientes
- ID y nombre:
- Actor principal/secundarios:
- Objetivo:
- Sujeto (SoI):
- Precondiciones:
- Disparador:
- Flujo principal numerado:
- Flujos alternativos:
- Excepciones:
- Postcondiciones:
- Necesidades B1 relacionadas:
- Flujos B3 relacionados:
- MoE B4 relacionadas:
- Supuestos/asuntos por validar:
- Criterios de aceptación:
