# Utiliser l'image python comme image de base (point de départ)
FROM python:3.12-slim

# répertoire de travail dans le conteneur
WORKDIR /app

# Copier en premier le fichier requirements.txt vers l'image docker (optimisation du cache Docker)
COPY requirements.txt .

# installer dépendances Python sans garde de cache pip dans la couche
RUN pip install --no-cache-dir -r requirements.txt

# copier le reste du code source
COPY . .

# port utilisé par l'application
EXPOSE 8080

# Variable d'environnement par défaut, permet à une image de tourner dans plusieurs environnements (dev, staging, prod)
ENV APP_ENV=production

# démarrage avec gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]




