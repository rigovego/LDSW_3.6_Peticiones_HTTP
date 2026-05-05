# Actividad 3.6: Peticiones HTTP
## Unidad 3 - Desarrollo de aplicaciones móviles

### Información del Estudiante
* **Nombre:** Rigoberto Velasquez
* **Carrera:** Licenciatura en Desarrollo de Sistemas Web
* **Institución:** Universidad de Guadalajara (UdeG)

---

### Objetivo de la Actividad
Implementar el consumo de datos externos mediante el protocolo HTTP, permitiendo que la aplicación interactúe con APIs de terceros para mostrar información dinámica en tiempo real

### Implementación Técnica
Para esta actividad se desarrolló un capturador de datos basado en la **PokeAPI**, aplicando los siguientes conceptos clave de Flutter:

1. **Paquete HTTP:** Uso de la librería `http` para realizar peticiones asíncronas de tipo GET hacia servidores externos
2. **Asincronismo (Futures):** Manejo de tiempos de espera de red mediante funciones `async` y `await`, evitando el bloqueo de la interfaz de usuario
3. **FutureBuilder:** Implementación de un widget que reacciona a los estados de la conexión:
    * **Cargando:** Muestra un indicador de progreso circular mientras se reciben los datos
    * **Éxito:** Despliega el nombre y la imagen del recurso obtenido
    * **Error:** Gestiona excepciones en caso de fallos de red o de API
4. **Mapeo de JSON:** Transformación de la respuesta cruda del servidor en un objeto de clase Dart para una manipulación de datos más segura

### Recursos Utilizados
* **API Externa:** [PokeAPI](https://pokeapi.co/)
* **Librerías:** `http: ^1.3.0
* **Assets:** Imagen de fondo personalizada (`back.png`) integrada vía `pubspec.yaml`.

---

### Vista Previa
La aplicación genera un ID aleatorio en cada consulta, obteniendo así información de distintos elementos de manera dinámica mediante el botón de refresco.