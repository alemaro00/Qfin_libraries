# all_libraries

Repository privata usata esclusivamente come archivio librerie Python.

## Obiettivo
- Tenere traccia delle librerie usate nei vari progetti/ambienti.
- Salvare set di dipendenze riutilizzabili.
- Installare velocemente le librerie in un ambiente virtuale attivo.

## Struttura
- `requirements/base.txt`: librerie comuni.
- `requirements/data-science.txt`: stack data/ML.
- `requirements/web.txt`: stack web/API.
- `requirements/dev-tools.txt`: strumenti di sviluppo.
- `requirements/project-template.txt`: template iniziale per nuovi ambienti.
- `scripts/add-library.ps1`: aggiunge una libreria in modo ordinato a un file requirements.
- `scripts/install-group.ps1`: installa un gruppo requirements nell'ambiente attivo.

## Uso rapido

### 1) Aggiungere una libreria a un gruppo
```powershell
./scripts/add-library.ps1 -Package "pandas==2.2.2" -Group "data-science"
```

### 2) Installare un gruppo nell'ambiente attivo
Attiva prima il tuo venv/conda, poi:
```powershell
./scripts/install-group.ps1 -Group "data-science"
```

### 3) Creare requirements di un singolo ambiente
Dentro l'ambiente attivo:
```powershell
pip freeze > requirements/my-env.txt
```

## Note GitHub (privata ma osservabile da te)
- La repository deve essere **Private** su GitHub.
- Tu puoi vederla sempre da GitHub web e dal client Git.
- Condividi accesso solo a collaboratori specifici (Settings -> Collaborators).
