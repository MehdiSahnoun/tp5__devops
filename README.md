# Atelier 5 — Chaîne CI/CD et mise en service

Projet **Campus Tasks** (API Flask + PostgreSQL) avec pipeline GitHub Actions, publication GHCR, déploiement staging et rollback.

## CI

Le workflow `.github/workflows/ci.yml` s'exécute sur `pull_request` et `push` sur `main` :
- **test** : installe les dépendances, exécute `pytest -q`, génère `report.xml` et publie l'artefact `rapport-tests` (`if: always()`).
- **docker-build** : dépend de `test` (`needs: test`) et construit l'image `campus-tasks:ci`.

## Release

Le workflow `.github/workflows/release.yml` se déclenche sur un tag `v*` et publie l'image :

```text
ghcr.io/mehdisahnoun/campus-tasks:<tag>
```

## Mise en service staging

```bash
cp .env.staging.example .env.staging
printf 'IMAGE_TAG=v1.0.0\n' > .env.deploy
docker compose --env-file .env.deploy -f compose.staging.yaml pull
docker compose --env-file .env.deploy -f compose.staging.yaml up -d
./scripts/wait-healthy.sh
```

## Rollback

```bash
printf 'IMAGE_TAG=v1.0.0\n' > .env.deploy
docker compose --env-file .env.deploy -f compose.staging.yaml up -d
./scripts/wait-healthy.sh
```

Le rollback réutilise une image déjà publiée ; on ne reconstruit jamais pendant un incident.
