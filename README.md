# Build a Docker Image with your Streamlit App

Dieses Repository enthält eine automatisierte Pipeline, die beim Erstellen eines GitHub-Releases ein fertiges Docker-Image der Streamlit-App baut und als herunterladbares Archiv bereitstellt.

## Aufbau des Docker-Images (Dockerfile)

* Basis-System & Arbeitsverzeichnis: Das Image startet auf Basis eines schlanken Debian-Systems mit vorinstalliertem Python 3.14 (python:3.14-slim) und legt /app als Arbeitsverzeichnis fest.
* System-Abhängigkeiten: Über apt-get werden grundlegende Compiler- und Build-Werkzeuge (build-essential) installiert, falls Python-Pakete beim Installieren kompiliert werden müssen.
* Code & Python-Pakete: Der gesamte Projektcode wird in den Container kopiert und alle benötigten Bibliotheken aus der requirements.txt installiert.
* Netzwerk & Healthcheck: Port 8501 (Standard-Port von Streamlit) wird nach außen freigegeben. Ein integrierter HEALTHCHECK prüft regelmäßig über /_stcore/health, ob der Streamlit-Server fehlerfrei antwortet.
* Startbefehl (`ENTRYPOINT`): Beim Starten des Containers wird automatisch `streamlit_app.py` auf Port `8501` gestartet und an `0.0.0.0` gebunden, damit die App über den Browser von außerhalb des Containers erreichbar ist.

## Automatisierter Release-Workflow (GitHub Actions)

Sobald auf GitHub ein neues Release veröffentlicht wird (release: created), läuft folgender Prozess automatisch ab:

* Code auschecken: GitHub Actions lädt den aktuellen Stand des Repositories auf einen temporären Ubuntu-Runner.
* Docker-Image bauen: Auf Basis des Dockerfile wird das Image lokal auf dem Runner gebaut und mit streamlit-app getaggt.
* Image exportieren & komprimieren: Das fertige Image wird mit docker save als Archiv gespeichert (optional komprimiert als .tar.gz), sodass es ohne Zugriff auf eine Docker-Registry transportiert werden kann.
* Release-Asset anhängen: Die Archivdatei wird automatisch als Download-Artefakt an das jeweilige GitHub-Release angehängt.

##

Das Deployment über ein .tar-Artefakt (auch Offline- oder Air-Gapped-Deployment genannt) ersetzt den klassischen Weg über eine Container-Registry wie Docker Hub. Statt das Image per docker pull aus dem Internet zu ziehen, transportierst du das fertig gebaute Image als Datei auf deinen Zielserver und importierst es dort direkt in die lokale Docker-Engine.

* Lade die Datei streamlit-app.tar (bzw. streamlit-app.tar.gz) auf GitHub unter Releases aus den Assets herunter.
* Auf dem Zielsystem (dort, wo Docker läuft) lädst du das Archiv mit docker load in den lokalen Image-Cache:

```bash
docker load -i streamlit-app.tar
```

* Sobald das Image geladen ist, startest du den Container genau wie jedes andere Docker-Image:

```bash
docker run -d \
  --name streamlit-app \
  -p 8501:8501 \
  streamlit-app:latest
```

## Lokales Ausführen des Release-Images

Um das heruntergeladene Image auf einem Zielsystem zu starten:

```bash
# 1. Image aus dem Release-Archiv in Docker laden
docker load -i streamlit-app.tar.gz

# 2. Container starten (inkl. Übergabe benötigter API-Keys als Umgebungsvariable)
docker run -d -p 8501:8501 -e HF_TOKEN="dein_api_key" --name streamlit-app streamlit-app
```
