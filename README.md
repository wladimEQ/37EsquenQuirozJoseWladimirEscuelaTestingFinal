Trabajo Final Karate - JWEQ

Este proyecto contiene un conjunto de pruebas automatizadas para la API de Swagger Petstore, desarrolladas utilizando el framework Karate.

Las pruebas cubren los principales endpoints del módulo User, incluyendo:

Creación de usuario

Creación de lista de usuarios

Consulta por username

Actualización de usuario

Eliminación de usuario

Login y Logout

Escenarios Happy Path y Unhappy Path

1. Prerrequisitos

Antes de ejecutar las pruebas, asegúrate de tener instalado y configurado lo siguiente:

Java 17 (o superior)

Apache Maven

Un IDE (recomendado: IntelliJ IDEA)

Variables de entorno

Configurar:

JAVA_HOME → ruta de instalación del JDK

M2_HOME → ruta de instalación de Maven

Agregar a PATH:

%JAVA_HOME%\bin

%M2_HOME%\bin

2. Ejecución de las Pruebas

Ubícate en la raíz del proyecto y ejecuta desde la consola.

Ejecutar todos los casos de prueba
mvn clean test -Dtest=UsersRunner
Ejecutar por tipo de prueba

Happy Path

mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @happypath"

Unhappy Path

mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @unhappypath"
Ejecutar un caso específico

Ejemplo:

mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @TEST-07"
3. Configuración del Runner

El proyecto utiliza el archivo:

UsersRunner.java

@Test
Karate testUsers() {
return Karate.run("PetUsers").relativeTo(getClass());
}
Importante

El valor dentro de:

Karate.run("PetUsers")

corresponde al archivo .feature que se desea ejecutar.

Si deseas ejecutar otro feature, solo cambia el nombre.

Ejemplos
Feature	Cambio en el Runner
PetUsers.feature	"PetUsers"
Store.feature	"Store"


Luego ejecutar nuevamente:

mvn clean test -Dtest=UsersRunner
4. Reportes

Después de la ejecución, Karate genera los reportes en:

target/karate-reports/

Abrir el archivo:

karate-summary.html
5. Consideraciones

La API Swagger Petstore es un servicio de demostración, por lo que algunos datos pueden reiniciarse.

Las carpetas target/ y .idea/ están excluidas mediante .gitignore.

Los escenarios están diseñados para ejecutarse de forma independiente.

Autor

Jose Wladimir Esquen Quiroz
Proyecto Final – Escuela de Testing