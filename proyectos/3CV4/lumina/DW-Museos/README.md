# Data Warehouse de Actividades Multidisciplinarias en Museos

## Descripción

Este proyecto consiste en el desarrollo de un Data Warehouse enfocado en el almacenamiento y análisis de información relacionada con las actividades culturales realizadas en diferentes museos e instituciones culturales.

El conjunto de datos contiene registros de actividades culturales de distintos periodos, permitiendo organizar y consultar información sobre eventos como música, danza, teatro, literatura, cine, cursos, talleres, visitas guiadas y conferencias.

El propósito es facilitar el análisis de las actividades culturales, identificando su distribución y comportamiento a través del tiempo y de las instituciones participantes.

## Tecnologías utilizadas

- PostgreSQL 18
- Docker
- Docker Compose
- CSV

## Estructura del proyecto

- `compose.yml`: configuración del entorno de PostgreSQL mediante Docker Compose. Antes de levantarlo, copia `.env.example` a `.env` y define tu propia `POSTGRES_PASSWORD`.
- `b2026_07_22_actividades_multidisciplinarias_red_museos2dotrim26.csv`: conjunto de datos utilizado como fuente de información.

## Fuente de datos

Archivo CSV con información de actividades multidisciplinarias realizadas en museos.

## Autora

Jennifer Mata López

Ingeniería en Sistemas Computacionales  
Escuela Superior de Cómputo – IPN
