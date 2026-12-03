# EcoTráfico-IoT: caso y alcance

## Descripción narrativa del problema
En las principales arterias viales de Lima Metropolitana, el crecimiento del parque automotor ha incrementado la presión sobre la movilidad urbana. Durante las horas de mayor circulación se forman congestiones en intersecciones y corredores viales. Los vehículos detenidos o desplazándose lentamente contribuyen a las emisiones y, en determinadas condiciones, coinciden con episodios de deterioro de la calidad del aire y aumento de la temperatura local. Peatones, conductores, vecinos y personas que realizan actividades cerca de las vías quedan expuestos a estas condiciones.

La Gerencia de Movilidad y Gestión Ambiental necesita comprender mejor la relación entre el comportamiento del tránsito y las condiciones ambientales. Sin embargo, la información disponible se encuentra fragmentada: las mediciones ambientales existentes no necesariamente se encuentran asociadas temporal y espacialmente con el flujo vehicular de cada intersección. Los reportes pueden proceder de distintas fuentes, tener diferentes frecuencias o presentar periodos sin información. Esta situación dificulta reconocer focos críticos, comparar zonas y comunicar oportunamente las condiciones que requieren atención.

Por ello, la Gerencia solicita a un equipo de Ingeniería de Sistemas una Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano. La plataforma deberá ofrecer información integrada de las variables observadas, identificar condiciones que superen determinados umbrales, emitir alertas y conservar datos históricos. La solución debe ser distribuida, autónoma y de bajo costo, y debe prepararse para incorporar en una etapa posterior capacidades de analítica predictiva.

## Variables de primera fase
1. Temperatura ambiente (°C).
2. Humedad relativa (%).
3. Calidad del aire (ICA y/o material particulado).
4. Concentración de CO₂ (ppm).
5. Flujo vehicular (vehículos/minuto).

Frecuencia de actualización: cada 5 segundos. Alertas locales: CO₂ > 1000 ppm, temperatura > 38 °C o ICA > 150; emisión local en menos de 500 ms. Flujo > 25 vehículos/minuto se considera congestión alta.

## Ficha del Sistema de Interés
- Nombre: Plataforma IoT Evolutiva para Monitoreo Ambiental y Flujo Vehicular Urbano (EcoTráfico-IoT).
- Propósito: integrar y presentar información ambiental y vehicular contextualizada, identificar condiciones que requieren atención, emitir alertas y conservar información histórica para apoyar la supervisión y gestión urbana.
- Frontera: el SoI es la plataforma completa considerada como una unidad. Entorno, actores, infraestructura de conectividad y futuro servicio analítico se representan como externos cuando corresponda.
- Primera fase: observación de cinco variables, integración temporal/espacial, alertas por umbrales definidos, consulta de información e históricos, conservación temporal ante pérdida de internet.
- Fase futura: predicción de picos de contaminación con 30 minutos de anticipación y recomendaciones preventivas. No forma parte de la funcionalidad comprometida de primera fase.
- Exclusiones actuales: diseño interno de sensores, ESP32, gateway, broker MQTT, base de datos, backend, interfaz concreta y entrenamiento de IA.

## Asuntos por validar
- Delimitación geográfica y selección de intersecciones piloto.
- Definición operacional de “mala calidad del aire” para condición crítica conjunta.
- Unidad exacta de “50 lecturas” conservadas: por variable, nodo o registro multivariable.
- Política de acceso y publicación de datos para ciudadanía.
- Reglas de validación de mediciones y tratamiento de datos inválidos.
- Mecanismo y evidencia de sincronización tras recuperar conectividad.
- Metas de MoE sin valor explícito en el caso.

## Frontera del SoI
- **Dentro del SoI (Caja Negra):** EcoTráfico-IoT como unidad capaz de recibir magnitudes observadas del entorno, integrar información, generar alertas locales, conservar/sincronizar datos y responder consultas autorizadas.
- **Fuera del SoI:** entorno vial/atmosférico; actores humanos; infraestructura/servicio de conectividad; servicio de analítica futura; autoridades externas. Estos interactúan con el SoI mediante flujos en la frontera.

## Supuestos y asuntos por validar


- ASV-01, Asunto por validar, Criterio operacional de “mala calidad del aire” para la condición crítica conjunta (congestión alta + mala calidad del aire), Afecta UC de condición crítica, reglas de alerta y MOE relacionadas, Gerencia/autoridad ambiental.
- ASV-02, Asunto por validar, Unidad exacta de “al menos 50 lecturas” conservadas: por variable, por nodo o por registro multivariable completo, Afecta MOE-03, UC-05 y criterios de aceptación de continuidad., Equipo técnico y Gerencia.
- ASV-03, Asunto por validar, Delimitación geográfica del piloto: intersecciones/corredores, cantidad de zonas y criterios de selección, Afecta contexto, cobertura, consultas por zona y línea base de MoE, Gerencia de Movilidad.
- ASV-04, Asunto por validar, Política de acceso/publicación de datos: qué información es pública, agregación, latencia permitida y restricciones de privacidad/seguridad, Afecta UC-04, FL-05 y MOE-05, Gerencia, legal/seguridad, comunicaciones.
- ASV-05, Asunto por validar, Reglas de validación de mediciones: rangos admisibles, datos faltantes, duplicados, fuera de rango o atrasados; tratamiento de datos inválidos, Afecta UC-02, UC-06, MOE-04 y confianza en alertas, Equipo técnico y analistas.
- ASV-06, Asunto por validar, Mecanismo y evidencia de sincronización tras recuperar conectividad: confirmación, orden temporal, manejo de duplicados y completitud, Afecta UC-05, FL-06 y MOE-03, Equipo técnico/operación.
- ASV-07, Supuesto, Las marcas temporales y referencias espaciales estarán disponibles o podrán asociarse a los registros para integración temporal/espacial, Sin este supuesto, la integración B1/B3 pierde sentido, Validar con fuente de datos del piloto.
- ASV-08, Supuesto, Los umbrales dados (CO₂ > 1000 ppm, T > 38 °C, ICA > 150, flujo > 25 veh/min) son configurables y versionables en la operación, aunque sus valores iniciales provienen del caso, Afecta gestión de alertas y trazabilidad de cambios, Validar con operación/Gerencia.