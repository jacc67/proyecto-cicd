# 1. Imagen base oficial de Python (versión ligera)
FROM python:3.15-slim

# 2. Actualiza parches de seguridad del SO sin interacción y limpia caché
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

# 3. Directorio de trabajo dentro del contenedor
WORKDIR /app

# 4. Copia los requisitos y los instala usando pip
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 3. Copiar la aplicación al contenedor
COPY app.py .

# 5. Exponer el puerto de Flask al exterior
EXPOSE 8000

# 6. Ejecutar la aplicación
ENTRYPOINT ["python"]
CMD ["app.py"]
