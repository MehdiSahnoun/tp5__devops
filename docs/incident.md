# Compte rendu d'incident — mise en service v0.9.0

1. **Que s'est-il passé** : la mise en service de `ghcr.io/mehdisahnoun/campus-tasks:v0.9.0` a exposé un endpoint `/health` qui renvoyait HTTP 500 (`{"status":"error","database":"down"}`), rendant le service non sain.
2. **Quand je l'ai su** : immédiatement après le déploiement, `./scripts/wait-healthy.sh` a échoué après 12 tentatives avec `curl: (22) The requested URL returned error: 500` puis `staging non sain`.
3. **Ce que j'ai fait** : j'ai consulté `docker compose -f compose.staging.yaml logs --tail=50 api`, confirmé que Gunicorn tournait mais que le healthcheck échouait, puis j'ai remis `IMAGE_TAG=v1.0.0` dans `.env.deploy` et relancé `docker compose --env-file .env.deploy -f compose.staging.yaml up -d`.
4. **Durée d'indisponibilité** : environ 2 minutes, le temps d'observer l'échec du contrôle de santé et d'exécuter le rollback.
5. **Ce qui empêcherait que cela se reproduise** : ne jamais déployer une image non validée par la CI, conserver les tags immuables, exiger le contrôle de santé post-déploiement et automatiser le rollback si `wait-healthy.sh` échoue.
