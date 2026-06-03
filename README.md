# gimnasio-tech - Sistema de Gestión Analítica para Gimnasios

Este proyecto presenta el diseño estructural y la implementación lógica de una base de datos relacional para optimizar la toma de decisiones en un complejo deportivo (`gimnasiotech`). El desarrollo abarca desde el modelado relacional (DDL) hasta la extracción de métricas de negocio complejas (DQL).

## 🛠️ Tecnologías Aplicadas
* **Motor:** MySQL Server
* **Interfaz:** MySQL Workbench
* **Enfoque:** Data Analytics & Relational Modeling

## 📊 Estructura del Modelo de Datos
El diseño consta de 4 entidades normalizadas para evitar la redundancia de datos:
1. **Socios:** Entidad independiente con la información demográfica de los clientes.
2. **Profesores:** Registro del staff técnico disponible.
3. **Clases:** Entidad dependiente asignada a un profesor específico (Relación 1:N).
4. **Inscripciones:** Tabla de hechos/intermedia encargada de romper la relación Muchos a Muchos (M:N) entre Socios y Clases.

## 📈 Lógica Analítica Destacada
El archivo principal contiene consultas SQL enfocadas en resolver necesidades del negocio:
* **Métricas de ocupación:** Uso de agrupaciones con `COUNT` y ordenamiento jerárquico.
* **Control estricto de aforo:** Implementación de restricciones de agregación mediante `HAVING` para identificar eventos de cupo límite sin sobrecargar el procesador.
* **Segmentación de clientes:** Cruce multifactorial (`INNER JOIN`) para identificar patrones de asistencia múltiple.
