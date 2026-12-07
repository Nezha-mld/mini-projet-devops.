# Image Python officielle
FROM python:3.12-slim

# Dossier de travail
WORKDIR /app

# Installer les dépendances
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier le code de l'application
COPY app.py .

# Port de l'application
EXPOSE 5000

# Démarrer l'application avec Waitress
CMD ["waitress-serve", "--listen=0.0.0.0:5000", "app:app"]
