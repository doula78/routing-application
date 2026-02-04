# Architecture fonctionnelle

## Flux principal

1. **reader** consomme les messages MQ (ISO20022 camt.053).
2. **extractor** lit les 500 premiers caractères du message, extrait le **compte débité**.
3. **lookup** vérifie l’existence du compte en base et récupère les **applications de sortie**.
4. **router** publie le message sur la/les files MQ correspondantes.
5. **audit** enregistre chaque étape en base (corrélation unique).

## Corrélation & audit

- Un **UUID** est généré dès la réception du message.
- Le même identifiant est propagé dans tous les services.
- Chaque service écrit une entrée dans `message_audit` avec :
  - `correlation_id`
  - `step`
  - `status`
  - `payload_excerpt` (optionnel)
  - `created_at`

## Remarques techniques

- Chaque nœud est un service **Java** (ex. Spring Boot).
- La lecture du compte se fait sur les **500 premiers caractères** du message.
- La cartographie **compte → applications** et **application → MQ** est en base.
