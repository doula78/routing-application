# Routing application (ISO20022 camt.053) — Java + Docker Desktop + Kubernetes

Ce dépôt fournit une **architecture de référence** et une **structure de déploiement** pour une application de routage de messages ISO20022 (camt.053). L’objectif est de vous aider à démarrer rapidement sur **Windows + Docker Desktop**, avec un déploiement local via `docker compose` et un **chemin clair vers Kubernetes**.

## Objectif fonctionnel

1. Consommer des messages ISO20022 (camt.053) depuis une file MQ.
2. Lire les **500 premiers caractères** du message afin d’identifier le **compte débité**.
3. Vérifier dans une base de données Postgres l’existence du compte et récupérer les **applications de sortie** associées.
4. Pour chaque application associée, **router le message** vers une file MQ dédiée.
5. Tracer toutes les étapes avec un **identifiant de corrélation unique** (audit).

## Architecture logique (nœuds)

- **reader** : consommation des messages MQ.
- **extractor** : lecture des 500 premiers caractères et extraction du compte.
- **lookup** : validation en base + récupération des applications de sortie.
- **router** : envoi du message vers les files MQ par application.
- **frontend** : IHM de paramétrage (table compte → applications, MQ, etc.).
- **db** : Postgres (données & audit).
- **mq** : broker MQ (exemple RabbitMQ ici).

> Chaque nœud est un service Java (ex. Spring Boot) conteneurisé.

## Démarrage local (Windows + Docker Desktop)

### Prérequis

- Docker Desktop installé et opérationnel.
- Git.
- JDK 17+ pour compiler les services Java.

### Lancer l’environnement local

```bash
docker compose up --build
```

Cela démarre :
- **RabbitMQ** (port 5672 + interface web 15672)
- **Postgres** (port 5432)
- Les services applicatifs (placeholders à remplacer par vos JARs)

> Les services applicatifs utilisent des **images locales** construites depuis `./services/*`. Les Dockerfiles sont prêts à accueillir vos JARs.

### Arrêt

```bash
docker compose down -v
```

## Base de données

Le schéma SQL proposé est dans `docs/database/schema.sql`.

- `account_application_map` : association compte → applications de sortie.
- `application_mq_map` : association application → file MQ.
- `message_audit` : trace des messages et des étapes.

## Déploiement Kubernetes

Un **squelette** de manifestes est fourni dans `k8s/base/`.

```bash
kubectl apply -f k8s/base/
```

> Pour la production, adaptez les **probes**, **ressources**, **secrets**, et le **stockage persistant**.

## Structure du dépôt

```
.
├─ docker-compose.yml
├─ services/
│  ├─ reader/
│  ├─ extractor/
│  ├─ lookup/
│  ├─ router/
│  └─ frontend/
├─ docs/
│  ├─ architecture.md
│  └─ database/schema.sql
└─ k8s/base/
```

## Prochaines étapes recommandées

1. Générer vos microservices Java (Spring Boot) dans `services/*`.
2. Connecter RabbitMQ + Postgres via variables d’environnement.
3. Implémenter le parsing ISO20022 camt.053 (parser XML).
4. Ajouter un système de corrélation (UUID) pour tracer l’audit.
5. Mettre en place la CI/CD pour builder/publier les images.
