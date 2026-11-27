# Build a Docker Image with your Streamlit App

Dieses Repository enthält eine automatisierte Pipeline, die beim Erstellen eines GitHub-Releases ein fertiges Docker-Image der Streamlit-App baut und als herunterladbares Archiv bereitstellt.

## Erstellen des Docker Image

In diesem Repo spiele verschiedene Files zusammen, mit deren Hilfe ein neues Docker Image erzeugt wird, in dem später unsere Streamlit-App läuft:

* `./app.py`: Das ist das **Python File** in dem wir unsere App erstellt haben, die später im Docker-Container laufen soll.
* `./requirements.txt`: Im **Requirements File** haben wir spezifiziert, welche Bibliotheken unsere App benötigt.
* `./Dockerfile`: Im **Docker File** definieren wir den Aufbau des Docker Image, in dem unsere App zuletzt verpackt wird. *Referenzen:* In diesem File verweisen wir auf `./app.py` und `./requirements.txt`.
* `./.github/workflows/build_docker_container.yml`: Im **Rezept File** dokumentieren wir, wie Github später unser Image Schritt für Schritt zusammenbaut. *Referenzen:* In diesem File verweisen wir auf `./Dockerfile`.

## Ablauf Build Prozess

Der Build Prozess wird durch `./.github/workflows/build_docker_container.yml` kontrolliert. Er läuft aber nicht automatisch ab. Stattdessen wartet Github mit dem Ausführen dieses Prozess darauf, dass wir ein neues Release erstellen. Folgender Abschnitt im YML-File drückt das aus:

```yml
    on:
    release:
        types: [created]
```

Wenn du ein neues Release deiner App veröffentlichen willst, committe zuerst alle Änderungen in deiner IDE und führe anschließend einen Push im `main` Branch durch. Anschließend kannst du in Github folgende Schritte ausführen:

1. **Release erstellen:** Auf der Repository-Hauptseite rechts auf `Releases` klicken. Anschließend auf der Release Seite oben rechts auf den Butten `Draft a new release` klicken.
2. **Tag erstellen:** Unter `Tag: Select tag` eine Versionsnummer eingeben (z. B. v1.0.0) und `Create new tag` wählen.
3. **Target auswählen:** Unter `Target: main` den gewünschten Branch auswählen, der für die Veröffentlichung verwendet werden soll. In der Regel verwenden wir hier den `main` Branch. Wir können aber auch jeden anderen Branch verwenden.
4. **Titel vergeben:** Unter `Release title` einen Titel für das Release frei vergeben (z. B. passend zu unserem Tag `Streamlit App V1.0.0`). Der Titel wird in der Release Liste angezeigt und kann von uns frei gewählt werden. Achte dabei auf eine möglichst sprechende Bezeichnung, damit sich die User später auskennen.
5. **Release Notes angeben:** Im Textfeld unter dem Titel kannst du eine ausführliche Release Beschreibung hinterlassen. Github wird hier jedenfalls alle Commits auflisten, die Teil dieses Release waren.
6. **Veröffentlichen:** Unten auf `Publish release` klicken – dadurch startet unter Actions automatisch der Docker-Build-Workflow.

Nach Abschluss des Workflows erscheint die fertige .tar-Datei beim Release unter Assets und kann heruntergeladen werden.

