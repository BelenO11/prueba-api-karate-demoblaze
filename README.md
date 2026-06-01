# 🔌 Prueba de API REST - DemoBlaze | Karate DSL

Automatización de pruebas REST para los servicios de **signup** y **login** de [DemoBlaze](https://api.demoblaze.com/) usando **Karate DSL + JUnit 5**.

---

## 🧪 Casos de prueba

### Signup — `POST /signup`

| ID | Caso | Entrada | Salida esperada |
|---|---|---|---|
| TC01 | Crear nuevo usuario | `username` nuevo + `password` | HTTP 200, respuesta vacía |
| TC02 | Usuario ya existente | `username` duplicado + `password` | HTTP 200, `"This user already exist."` |

### Login — `POST /login`

| ID | Caso | Entrada | Salida esperada |
|---|---|---|---|
| TC03 | Credenciales correctas | `username` válido + `password` en Base64 | HTTP 200, token `"Auth_..."` |
| TC04 | Credenciales incorrectas | `username` inválido + `password` en Base64 | HTTP 200, `"User does not exist."` |

---

## 🏗️ Tecnologías utilizadas

| Tecnología | Versión |
|---|---|
| Java | 11+ |
| Maven | 3.8+ |
| Karate DSL | 1.4.1 |
| JUnit | 5.10.0 |

---

## 📁 Estructura del proyecto

```
ejercicio2-karate/
├── pom.xml
└── src/
    └── test/
        └── java/
            ├── karate-config.js
            └── co/prueba/api/
                ├── ApiRunner.java
                ├── signup.feature
                └── login.feature
```

---

## ⚙️ Pre-requisitos

- [Java JDK 11+](https://adoptium.net/) instalado → verificar: `java -version`
- [Maven 3.8+](https://maven.apache.org/download.cgi) instalado → verificar: `mvn -version`
- Conexión a Internet activa (las pruebas consumen la API real de DemoBlaze)

---

## 🚀 Instrucciones de ejecución

### 1. Clonar el repositorio
```bash
git clone <url-de-este-repositorio>
cd ejercicio2-karate
```

### 2. Instalar dependencias
```bash
mvn clean install -DskipTests
```

### 3. Ejecutar todas las pruebas
```bash
mvn test
```

### 4. Ejecutar solo Signup
```bash
mvn test -Dtest=ApiRunner#testSignup
```

### 5. Ejecutar solo Login
```bash
mvn test -Dtest=ApiRunner#testLogin
```

### 6. Ver el reporte
Abrir en el navegador:
```
target/karate-reports/karate-summary.html
```

---

## 📊 Reporte

Karate genera automáticamente un reporte HTML con:
- ✅ Estado de cada escenario
- 📋 Request y Response completos de cada llamada
- 🔍 Detalle de cada assertion ejecutada

Ubicación del reporte: `target/karate-reports/karate-summary.html`

---

## 📝 Nota técnica

> La API de DemoBlaze requiere que el campo `password` en `/login` se envíe **codificado en Base64**. Karate maneja esta codificación internamente usando `Java.type('java.util.Base64')`.
>
> Todos los endpoints retornan **HTTP 200** incluso en casos de error; la validación se realiza sobre el cuerpo de la respuesta.

---

## 🔍 Hallazgos y conclusiones

Ver el archivo [`conclusiones.txt`](./conclusiones.txt) para los hallazgos de seguridad y bugs encontrados en la API.
