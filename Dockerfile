#Define la imagen base oficial del sistema para el contenedor
FROM almalinux:9

#Actualiza los repositorios e instalar git, curl, editor nano y compilador gcc con dnf
RUN dnf update -y && dnf install -y --allowerasing git curl nano gcc && dnf clean all

# Crea un grupo y un usuario sin privilegios de administrador
RUN useradd -m -s /bin/bash usuario_app

# Establece el directorio dentro del contenedor
WORKDIR /home/usuario_app

# Cambia el usuario por defecto al usuario sin permisos
USER usuario_app

# comando por defecto al iniciar el contenedor 
CMD ["/bin/bash"]

