# Garmin Social Counter

Une application de montre pour compter manuellement ses flatulences au fil de la journée et, si on le souhaite, comparer son total avec celui de ses amis.

**État du projet** — Cadrage de la première version pour **Garmin Venu 3**. Le [plan de livraison](NEXT_STEPS.md) couvre le premier prototype hors ligne, les essais entre amis et la soumission au Connect IQ Store.

## Utilisation envisagée

1. Toucher **+** pour ajouter une unité. **Annuler** corrige la dernière saisie du jour.
2. Consulter le total du jour, même sans téléphone. Le compteur repart à zéro à minuit, heure locale.
3. Pour partager son total, associer sa montre à un compte et transmettre un code d’invitation à un ami.
4. Après acceptation des deux côtés, chacun voit le total du jour de l’autre et l’heure de la dernière synchronisation. Chacun peut arrêter le partage à tout moment.

Le mode individuel fonctionne sans compte. Le classement entre amis est une option pour plus tard.

## Reprendre avec Codex

Lire la [spécification du MVP](SPEC.md), puis valider les choix de l’étape 0 du [plan](NEXT_STEPS.md). Le premier prototype doit fonctionner hors ligne sur Venu 3. Le partage sera testé avec un service simulé avant le choix de l’hébergement et de l’authentification. Supabase est exclu.

## Références Garmin

- [Démarrer avec Connect IQ](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)
- [Soumettre une application Connect IQ](https://developer.garmin.com/connect-iq/submit-an-app/)
