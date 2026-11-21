# OPT - Programacion declarativa (GII) PER-16436

Actividad 01 -- Problema para resolver comparando paradigmas

<p align="left">
    <img src="https://estudiar.unir.net/wp-content/uploads/2022/01/Unir_2021_logo_color.svg" height=80>
</p>

---


# Creación de `devcontainers`

El presente proyecto incluye una definición de entorno de desarrollo basado en `devcontainers`.
Para ello, se incluye una pila de aplicación definida en el archivo `Docker/docker-compose.haskell.yaml`, donde se desplegará un servicio llamado `app`. Este servicio está construido usando una imagen Docker `docker.io/haskell:slim-bookworm`.

### Archivo `.env`
---

No olvidar de crear un archivo `.env` en la carpeta `Docker/`. El contenido de este fichero vendrá a ser el que se muestra a continuación:

```env
COMPOSE_PROJECT_NAME=unir
DOCKER_BUILDKIT=1
APP_IP_ADDRESS=172.18.0.3
APP_PORT=50000
```
### Archivo `docker-compose.haskell.yaml`
---

A la hora de customizar nuestro `docker-compose.haskell.yaml`, bastaría con editar la siguiente sección del ```yaml```

```yaml
x-env_variables: &env-vars
    environment:
      - APP_IP_ADDRESS=${APP_IP_ADDRESS:-172.18.0.3}
      - APP_PORT=${APP_PORT:-50000}
```

### Compilar aplicación

En primer lugar, se deberá desplegar el `devcontainer`, y una vez se esté conectado al mismo, realizaremos los siguientes pasos:

1. Para compilar la aplicación, ejecutar los siguientes comandos:

```shell
cd /workspace/src
ghc coloreado.hs -o coloreado
```

2. Este comando creará el binario `coloreado`, el cual se podrá ejecutar con los siguientes comandos:

```shell
cd /workspace/src
./coloreado
```

## Licencia

Véase [```LICENSE.```](./LICENSE)