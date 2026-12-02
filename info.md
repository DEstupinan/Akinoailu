# Akinoailu 🧠

Akinoailu es una versión de Akinator construida con un enfoque de **programación declarativa**. Utiliza **React** para el frontend, **SWI-Prolog** como motor de inferencia lógica en el backend, y **PostgreSQL** como base de datos relacional para escalar a más de 200,000 personajes.

## 🏗️ Arquitectura

El proyecto sigue una arquitectura Cliente-Servidor separando las responsabilidades:

*   **Frontend (React):** Interfaz de usuario. Hace peticiones HTTP al backend.
*   **Backend (SWI-Prolog):** El "cerebro". Se encarga de la lógica de deducción y la estrategia matemática para elegir la mejor pregunta. Corre en un servidor web (puerto 8000).
*   **Base de Datos (PostgreSQL):** El "almacén". Guarda los personajes, atributos y el historial de partidas. Corre en Docker.

## 📂 Estructura del Proyecto

```text
Akinoailu/
├── .env                   # Variables de entorno (credenciales de BD)
├── docker-compose.yml     # Infraestructura (PostgreSQL en Docker)
├── frontend/              # Código de React
│   └── src/
└── backend/               # Código de SWI-Prolog
    ├── motor.pl           # Punto de entrada
    ├── db.pl              # Conexión ODBC a PostgreSQL
    ├── api.pl             # Servidor HTTP (endpoints para React)
    ├── estado.pl          # Manejo del estado de la partida
    ├── logica.pl          # Motor de deducción
    └── estrategia.pl      # Algoritmo de selección de preguntas

## ⚙️ Requisitos Previos (Entorno Local)

Para correr este proyecto en Windows, necesitas:
-Docker Desktop instalado y corriendo.
-SWI-Prolog instalado (versión 64 bits).
-Node.js (versión 18+) para el frontend.
-Driver ODBC de PostgreSQL (psqlODBC) de 64 bits.