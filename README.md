# Local SearXNG

Proste skrypty do lokalnej instalacji [SearXNG](https://github.com/searxng/searxng).

## Użycie

```bash
./install_searxng.sh [TARGET_DIR] [PORT]  # klonuje/instaluje, domyślnie ./searxng :8888
./start.sh [TARGET_DIR]                    # uruchamia instancję
./status.sh [TARGET_DIR]                   # pokazuje stan, PID, port, URL
./stop.sh [TARGET_DIR]                     # zatrzymuje instancję
```

## Uwagi

- Domyślny adres: `http://127.0.0.1:8888`
- W konfiguracji jest włączony format `json` (`search.formats: [html, json]`) — wygodne do lokalnych skryptów OSINT lub podpięcia pod modele AI bez płatnego Search API.
- `secret_key` jest generowany dynamicznie przy tworzeniu `settings.yml` (`secrets.token_hex`).
- Katalog `searxng/` jest ignorowany przez Git (`.gitignore`), bo zawiera sklonowane repo, venv i lokalny config.
