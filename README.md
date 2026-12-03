# Outlook Booking Demo

Site de test minimal pour embarquer **Microsoft Bookings** (disponibilités Outlook → RDV → calendrier Outlook), déployable sur **Dokploy**.

## Pourquoi pas cal.diy ?

[cal.diy](https://github.com/calcom/cal.diy) est un **Cal.com self-hosté complet** (Postgres, auth, intégrations MS Graph, Docker lourd). Utile si vous voulez votre propre plateforme de scheduling.

Pour votre besoin actuel (sites → dispo Outlook → RDV dans Outlook → partage SDR), **Microsoft Bookings** est plus simple :

| Besoin | Bookings | cal.diy |
| --- | --- | --- |
| Lire la dispo Outlook | Natif | Via intégration Office 365 + Azure app |
| Écrire le RDV dans Outlook | Natif | Via intégration |
| Partager avec des SDR | Staff Bookings / calendrier partagé | Comptes Cal.diy (teams EE retirées) |
| Mise en place | ~15–30 min | Plusieurs heures + DB |
| Ce repo | iframe Bookings | Non nécessaire |

Gardez cal.diy pour plus tard si vous voulez une UX custom / multi-produit hors Microsoft.

## Prérequis

1. Compte Microsoft 365 avec **Bookings**
2. Une **Shared booking page** publiée : [outlook.office.com/bookings](https://outlook.office.com/bookings)
3. Le lien public de la page (bouton *Copy link* / *Embed*)

## Déploiement Dokploy

1. Créez une app depuis ce dépôt Git
2. Type : **Docker Compose** (ou Dockerfile)
3. Ajoutez la variable d’environnement :

```env
BOOKINGS_URL=https://outlook.office.com/book/VotreBusiness@domaine.com/
```

4. Déployez, ouvrez l’URL publique, réservez un créneau test
5. Vérifiez l’événement dans Outlook (et côté staff SDR si configuré)

### Compose local

```bash
cp .env.example .env
# éditez BOOKINGS_URL
docker compose up --build
```

Puis ouvrez [http://localhost:8080](http://localhost:8080).

## Test à valider

1. Les créneaux affichés = vos dispos Outlook
2. Une réservation crée bien un événement Outlook
3. Les SDR ajoutés comme staff voient / gèrent le RDV
4. Le même `BOOKINGS_URL` peut être collé sur vos autres sites (iframe ou bouton)

## Structure

```
public/           # site statique
Dockerfile        # nginx + injection BOOKINGS_URL au démarrage
docker-compose.yml
```
