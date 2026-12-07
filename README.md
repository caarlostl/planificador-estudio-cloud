# **Planificador de estudio en la nube**

## Estrategia de ramas y commits

El repositorio utilizará `main` como rama principal, que contendrá la versión estable del proyecto. Para desarrollar nuevas funcionalidades o realizar cambios, se crearán ramas independientes a partir de `main`, siguiendo una estrategia basada en *feature branches*. Una vez finalizados los cambios, se integrarán en `main` mediante un Pull Request.

Los commits seguirán una convención semántica para identificar el tipo de cambio realizado, utilizando prefijos como `feat:` para nuevas funcionalidades, `fix:` para correcciones, `docs:` para cambios en la documentación y `refactor:` para reorganizaciones del código.

## **1. Descripción del dominio**

La idea de este proyecto es crear una aplicación web que ayude a los estudiantes a organizar mejor su tiempo de estudio. Muchas veces, al tener varias asignaturas y trabajos pendientes, resulta complicado decidir por qué tarea empezar y cuánto tiempo dedicar a cada una. Por eso, la aplicación permitirá organizar las asignaturas y sus tareas teniendo en cuenta aspectos como la fecha de entrega, la dificultad, la importancia y el tiempo que se calcula que llevará realizarlas.

Cada estudiante tendrá su propio espacio dentro de la aplicación, donde podrá añadir sus asignaturas y tareas e indicar las horas que tiene disponibles para estudiar cada día. A partir de esa información, la aplicación generará una propuesta de planificación que podrá modificar si necesita adaptarla a sus circunstancias. También podrá marcar las tareas que haya terminado y consultar su progreso. Además, cada estudiante tendrá sus propios datos, de manera que su información no se mezcle con la de otros usuarios.

## **2. Casos de uso**

Los principales casos de uso de la aplicación son:

- **Gestión de asignaturas y tareas:** el estudiante podrá añadir sus asignaturas y registrar las tareas que tiene pendientes, indicando su fecha de entrega, importancia, dificultad y duración aproximada.
- **Configuración del tiempo disponible:** podrá indicar cuántas horas tiene para estudiar cada día.
- **Generación del plan de estudio:** la aplicación propondrá una distribución de las tareas teniendo en cuenta el tiempo disponible del estudiante, las fechas límite, la importancia, la dificultad y la duración estimada de cada tarea.
- **Modificación del plan:** el estudiante podrá realizar cambios en la planificación para adaptarla a sus necesidades.
- **Seguimiento del trabajo:** podrá marcar las tareas como completadas y consultar cuáles siguen pendientes.
- **Gestión de la información personal:** cada estudiante podrá consultar y modificar sus propios datos sin acceder a la información de otros usuarios.

## **3. Relación con las características esenciales del Cloud Computing (NIST SP 800-145)**

El planificador de estudio se plantea como una aplicación web alojada en la nube, lo que permitiría que los estudiantes utilizaran sus funcionalidades sin tener que instalar la aplicación en sus propios equipos. A continuación, se explica cómo se relaciona el proyecto con las cinco características esenciales del Cloud Computing definidas en NIST SP 800-145.

### **3.1. Autoservicio bajo demanda**

El planificador dispondrá de los recursos informáticos necesarios para funcionar y permitir que los estudiantes utilicen sus funcionalidades cuando las necesiten. Además, la infraestructura se configurará para que los recursos necesarios puedan asignarse automáticamente según las necesidades del servicio, sin que sea necesaria la intervención manual del proveedor en cada solicitud.

### **3.2. Acceso amplio a la red**

Al tratarse de una aplicación web, el planificador podrá utilizarse a través de la red desde distintos dispositivos, como ordenadores, portátiles, tabletas o móviles, siempre que dispongan de conexión a Internet. Así, el estudiante podrá consultar sus tareas, revisar su planificación o actualizar su progreso desde diferentes dispositivos, sin tener que utilizar necesariamente el mismo equipo. Este acceso deberá combinarse con medidas que protejan la información personal de cada usuario.

### **3.3. Agrupación o asignación común de recursos**

La infraestructura en la nube podrá compartir recursos físicos y virtuales entre los distintos usuarios de la aplicación. Por ejemplo, no sería necesario dedicar un servidor físico diferente a cada estudiante, sino que varios usuarios podrían utilizar los recursos de una misma infraestructura. La capacidad disponible se podría asignar y redistribuir según las necesidades del servicio; pero aunque los recursos sean compartidos, la aplicación deberá mantener separados los datos de cada estudiante, de modo que cada usuario solo pueda consultar y gestionar su propia información.

### **3.4. Rápida elasticidad**

El número de estudiantes que utilicen el planificador podría variar a lo largo del tiempo, por ejemplo, durante los periodos de exámenes o de entrega de trabajos. Por ello, sería conveniente que la infraestructura pudiera aumentar automáticamente los recursos disponibles cuando crezca la demanda y reducirlos cuando disminuya. Esta capacidad permitiría adaptar el servicio al número de usuarios y evitar mantener permanentemente la misma cantidad de recursos, incluso cuando no fueran necesarios.

### **3.5. Servicio medido**

El consumo de los recursos utilizados por el planificador podrá medirse y controlarse para conocer el uso de la capacidad de procesamiento, el almacenamiento y otros recursos de la infraestructura. Esta información permitirá conocer los costes asociados al alojamiento de la aplicación y valorar si los recursos utilizados se ajustan a las necesidades del servicio. De esta manera, será posible llevar un seguimiento del consumo y tomar decisiones sobre el uso de la infraestructura.

## **4. Mapeo de actores según NIST SP 500-292**

En el planificador de estudio intervienen distintos actores relacionados con el uso y la gestión de los servicios en la nube. Cada uno tiene una función y puede influir de una forma u otra en los costes del proyecto.

### **4.1. Consumidor de la nube**

Será el estudiante que utilice la aplicación para organizar sus tareas y consultar su planificación. Podrá acceder desde distintos dispositivos sin necesitar una infraestructura propia, lo que facilita su uso y evita gastos individuales en servidores.

### **4.2. Proveedor de la nube**

Será la empresa que proporcione los recursos necesarios para alojar la aplicación y almacenar los datos. Esto evita comprar servidores propios, aunque será necesario controlar el consumo para no generar costes innecesarios.

### **4.3. Intermediario de la nube**

Facilita la gestión o combinación de servicios de distintos proveedores. En principio, el proyecto podría prescindir de él si utiliza un único proveedor, simplificando la solución y evitando posibles gastos adicionales.

### **4.4. Auditor de la nube**

Revisa aspectos como la seguridad y el cumplimiento de los requisitos. Su función permitiría comprobar que los datos de los estudiantes están protegidos. Aunque una auditoría puede tener un coste, también ayuda a detectar problemas y prevenir gastos futuros.

### **4.5. Operador de la nube**

Es quien proporciona la conectividad entre el proveedor de la nube y el consumidor. En este proyecto, esta función la desempeñaría el operador de telecomunicaciones cuya red permite a los estudiantes acceder a la aplicación a través de Internet.

### **4.6. Impacto económico**

La nube permite comenzar con una inversión inicial reducida, sin comprar servidores propios. No obstante, será importante controlar los gastos de alojamiento y almacenamiento, utilizando los recursos necesarios para mantener un servicio adecuado y poder ampliarlo si aumenta el número de usuarios.

## **5. Diagrama de arquitectura**

![Arquitectura del sistema](imagenes/hito1/DiagramaArquitectura.png)

## **6. Especificación de la API REST**

La aplicación contará con tres microservicios que se repartirán las distintas funcionalidades del planificador. La comunicación entre ellos se realizará mediante HTTP/REST y se utilizará JSON para intercambiar información. El acceso desde el navegador se hará mediante HTTPS y las operaciones que lo requieran estarán protegidas mediante autenticación.

### **6.1. Microservicio de usuarios**

Este microservicio se encargará de gestionar las cuentas de los estudiantes y permitirles acceder a la aplicación.

| Método HTTP | Ruta | Descripción |
|---|---|---|
| `POST` | `/usuarios/registro` | Crear una cuenta de usuario. |
| `POST` | `/usuarios/login` | Iniciar sesión y obtener un token de autenticación. |
| `GET` | `/usuarios/perfil` | Consultar los datos de la cuenta del usuario autenticado. |

### **6.2. Microservicio de asignaturas y tareas**

Permitirá gestionar las asignaturas y las tareas de cada estudiante, registrar su estado y configurar el tiempo disponible para estudiar.

| Método HTTP | Ruta | Descripción |
|---|---|---|
| `GET` | `/asignaturas` | Consultar las asignaturas del estudiante. |
| `POST` | `/asignaturas` | Añadir una nueva asignatura. |
| `GET` | `/tareas` | Consultar las tareas registradas. |
| `POST` | `/tareas` | Crear una tarea asociada a una asignatura. |
| `PUT` | `/tareas/{id}` | Modificar los datos de una tarea. |
| `PATCH` | `/tareas/{id}/completada` | Marcar una tarea como completada. |
| `PUT` | `/disponibilidad` | Establecer las horas disponibles para estudiar. |

### **6.3. Microservicio de planificación**

Este microservicio se ocupará de generar una propuesta de estudio a partir de las tareas pendientes y del tiempo disponible del estudiante. También permitirá consultar y modificar los planes generados.

| Método HTTP | Ruta | Descripción |
|---|---|---|
| `POST` | `/planificaciones` | Generar una nueva planificación de estudio. |
| `GET` | `/planificaciones/actual` | Consultar la planificación actual del estudiante. |
| `PUT` | `/planificaciones/{id}` | Modificar una planificación existente. |

### **6.4. Ejemplos de intercambio de información**

Para registrar una tarea, se enviará una petición `POST /tareas` con los datos necesarios en formato JSON. Por ejemplo:

**Petición:**

```json
{
  "asignatura_id": 1,
  "titulo": "Práctica de Cloud Computing",
  "fecha_entrega": "2026-11-15",
  "importancia": "alta",
  "dificultad": 3,
  "duracion_estimada": 120
}
```

**Respuesta de ejemplo:**

```json
{
  "id": 25,
  "asignatura_id": 1,
  "titulo": "Práctica de Cloud Computing",
  "estado": "pendiente"
}
```

Al iniciar sesión, el microservicio de usuarios devolverá un token de acceso que permitirá a los demás microservicios identificar al estudiante y garantizar que cada usuario solo pueda acceder a sus propias tareas y planificaciones.

## **7. Empaquetado Cloud Native, entorno local e integración continua**

En el hito 2, se han preparado los tres microservicios para ejecutarse mediante contenedores Docker. También se ha configurado un entorno local con Docker Compose y un flujo de integración continua mediante GitHub Actions.

### **7.1. Contenerización de los microservicios**

Se ha creado un `Dockerfile` para cada uno de los tres microservicios: usuarios, asignaturas y tareas, y planificación.

Los Dockerfiles utilizan construcción multietapa (*multi-stage builds*), separando la instalación de dependencias de la ejecución de la aplicación. Se han utilizado imágenes base ligeras de Python para reducir el tamaño de las imágenes y se ha configurado la ejecución mediante un usuario no privilegiado.

También se ha organizado la instalación de dependencias para aprovechar la caché de Docker y se han expuesto los puertos correspondientes a cada servicio.

### **7.2. Orquestación con Docker Compose**

Se ha creado el archivo `compose.yaml` para levantar todo el entorno local mediante un único comando. La configuración incluye cuatro contenedores: los tres microservicios y una instancia de PostgreSQL.

Cada microservicio utiliza su propia base de datos dentro de PostgreSQL, evitando mezclar la información de los distintos componentes. Para mantener los datos al reiniciar los contenedores, se ha configurado un volumen persistente.

También se han definido dos redes internas:
- `microservices`: permite la comunicación entre los microservicios.
- `database`: permite que los microservicios accedan a PostgreSQL.

La base de datos solo está conectada a la red `database`, mientras que los microservicios participan en ambas redes para poder comunicarse entre sí y acceder al almacenamiento.

Las variables de entorno se gestionan mediante un archivo `.env`, cuyo formato se recoge en `.env.example`. 

En `.env`, se deben configurar las credenciales de PostgreSQL (`POSTGRES_USER` y `POSTGRES_PASSWORD`), asignando el nombre de usuario y la contraseña que se deseen. Estos mismos valores deben utilizarse en las correspondientes partes de las URL de conexión definidas en `.env`. También se debe configurar la clave secreta para la autenticación JWT (`JWT_SECRET_KEY`). Esta última puede ser cualquier cadena de texto, aunque se recomienda generar una clave aleatoria para mejorar la seguridad.

Para iniciar el entorno completo se utiliza:

```bash
docker compose up -d --build
```

### **7.3. Integración continua con GitHub Actions**

Se ha configurado un flujo de trabajo en `.github/workflows/ci.yml` que se ejecuta cuando se realiza un `push` o se abre una `pull_request` hacia la rama `main`.

El proceso realiza las siguientes comprobaciones:

- Instala las dependencias de los tres microservicios y las herramientas de desarrollo.
- Ejecuta Ruff para comprobar la calidad del código.
- Ejecuta las pruebas unitarias y de integración mediante Pytest, incluyendo las pruebas de persistencia con PostgreSQL.
- Comprueba los Dockerfiles mediante Hadolint.
- Construye las tres imágenes Docker para verificar que pueden generarse correctamente.

Además, cuando los cambios se integran mediante un `push` en `main`, se construyen y publican automáticamente las imágenes en GitHub Container Registry (GHCR). Cada imagen se publica con dos etiquetas: el hash del commit y `latest`, lo que permite identificar la versión concreta y disponer de una referencia a la última imagen publicada.

### **7.4. Seguridad y autenticación**

Se ha incorporado autenticación mediante tokens JWT. El microservicio de usuarios genera un token al iniciar sesión, que los demás microservicios utilizan para identificar al estudiante que realiza cada petición.

Las operaciones protegidas comprueban el token recibido y utilizan el identificador del estudiante para limitar el acceso a sus propios datos. De esta forma, no se depende de un identificador enviado directamente en el cuerpo de la petición.

También se almacenan las contraseñas mediante hash con Argon2, evitando guardar las contraseñas originales en la base de datos.

Para probar las operaciones protegidas, primero es necesario registrar un usuario e iniciar sesión mediante los endpoints correspondientes del microservicio de usuarios, disponible en `http://localhost:8000/docs`. Al iniciar sesión correctamente, se obtiene un token JWT que deberá utilizarse para autenticar las peticiones a los endpoints que lo requieran de los otros microservicios.

Para ello, al acceder a la documentación Swagger de asignaturas y tareas (`http://localhost:8001/docs`) o de planificación (`http://localhost:8002/docs`), hay que pulsar el botón `Authorize` e introducir el token obtenido durante el inicio de sesión. Una vez autorizado, Swagger incluirá automáticamente el token en las peticiones protegidas de ese microservicio, sin necesidad de introducirlo en cada operación.

## 8. Aprovisionamiento con Infraestructura como Código (IaC)

Este apartado corresponde al trabajo realizado del hito 3, donde se ha utilizado Terraform para definir y desplegar la infraestructura del proyecto en Microsoft Azure mediante Infraestructura como Código (IaC).

Se ha creado una arquitectura formada por recursos de red, seguridad, computación y almacenamiento, organizados en módulos. Además, se ha realizado una prueba del patrón Reconciler para comprobar cómo Terraform detecta y corrige modificaciones realizadas manualmente sobre la infraestructura.

### 8.1 Infraestructura desplegada

La infraestructura se ha desplegado en la región `belgiumcentral` de Azure e incluye los siguientes recursos:

- **Red:** una red virtual (`10.0.0.0/16`) dividida en una subred pública (`10.0.1.0/24`) y otra privada (`10.0.2.0/24`), con sus respectivas tablas de rutas.
- **Seguridad:** un grupo de seguridad de red (NSG) con reglas para permitir el acceso SSH desde una IP concreta y el tráfico HTTP por el puerto 80.
- **Computación:** una máquina virtual Ubuntu 24.04 LTS, de tamaño `Standard_B2ls_v2`, con acceso mediante SSH.
- **Persistencia:** un disco administrado de 10 GB conectado a la máquina virtual.

### 8.2 Organización de Terraform

La configuración se ha dividido en módulos para separar las distintas partes de la infraestructura:

```text
terraform/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
└── modules/
    ├── network/
    ├── security/
    ├── compute/
    └── persistence/
```

Cada módulo contiene sus propios ficheros `main.tf`, `variables.tf` y `outputs.tf`.

El fichero principal coordina los módulos, mientras que `providers.tf` configura el proveedor de Azure. Las variables permiten adaptar la configuración y `outputs.tf` define los datos que Terraform devuelve al terminar, como las direcciones IP de la máquina virtual y los identificadores de los recursos.

## 8.3 Estado remoto

Para almacenar el estado de Terraform se ha configurado un backend remoto mediante Azure Storage.

Se ha creado la cuenta de almacenamiento `planestudiotfstate26`, con un contenedor denominado `tfstate`, donde se guarda el fichero `planificador-estudio.tfstate`.

El backend utiliza Microsoft Entra ID para autenticarse y Azure Storage permite bloquear el estado durante las operaciones de Terraform, evitando modificaciones simultáneas. Además, `.gitignore` excluye `terraform.tfvars` y los ficheros de estado locales, mientras que `.terraform.lock.hcl` se mantiene en Git para fijar las versiones de los proveedores.

### 8.4 Despliegue de la infraestructura

Para preparar y comprobar la configuración se ejecutaron los siguientes comandos:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Tras confirmar el plan, Terraform creó los recursos definidos. También se comprobó que la máquina virtual funcionaba correctamente y permitía el acceso mediante SSH.

**Evidencia del despliegue inicial:**

![Despliegue inicial](imagenes/hito3/01_EstadoInicial.png)

### 8.5 Comprobación del patrón Reconciler

Para comprobar el funcionamiento de este patrón se modificó manualmente desde el portal de Azure la regla `Allow-HTTP` del grupo de seguridad de red, cambiando el puerto de destino de 80 a 8080.

**Modificación manual:**

![Edición de la regla](imagenes/hito3/02_InduccionDriftEdicion.png)

![Regla modificada](imagenes/hito3/03_InduccionDriftAzure.png)

A continuación, se ejecutó:

```bash
terraform plan
```

Terraform detectó que el puerto configurado en Azure (`8080`) no coincidía con el definido en el código (`80`). Por tanto, propuso actualizar el grupo de seguridad para recuperar la configuración original.

**Detección del cambio:**

![Detección del drift](imagenes/hito3/04_DeteccionDrift.png)

Para corregirlo, se ejecutó:

```bash
terraform apply
```

Después de aplicar los cambios, se comprobó mediante Azure CLI que el puerto había vuelto a ser el 80.

**Comprobación de la reconciliación:**

![Reconciliación](imagenes/hito3/05_ReconciliacionDrift.png)

### 8.6 Destrucción de la infraestructura

Una vez finalizadas las pruebas, se eliminaron los recursos desplegados mediante:

```bash
terraform destroy
```

La operación finalizó correctamente. Para comprobar que el grupo de recursos de la aplicación había desaparecido, se ejecutó:

```bash
az group exists --name planificador-estudio-dev-rg
```

El resultado obtenido fue `false`. También se comprobó que el estado de Terraform ya no contenía recursos gestionados mediante:

```bash
terraform state list
terraform show
```

**Evidencias de la eliminación:**

![Destrucción de recursos](imagenes/hito3/06_TerraformDestroy.png)

![Comprobación del estado final](imagenes/hito3/07_EstadoFinal.png)

Se ha conservado el almacenamiento remoto utilizado para guardar el estado de Terraform, ya que se creó de forma independiente a la infraestructura de la aplicación.

### 8.7 Conclusiones

Con este hito se ha conseguido aprovisionar la infraestructura del proyecto en Azure mediante Terraform, utilizando una organización modular.

La prueba del patrón Reconciler ha permitido comprobar que Terraform detecta las modificaciones realizadas manualmente y puede restaurar la configuración definida en el código. Finalmente, se ha eliminado la infraestructura desplegada y comprobado que no quedan recursos de la aplicación activos.
