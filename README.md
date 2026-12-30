# Garmin Social Counter

Une application de montre pour compter manuellement ses flatulences au fil de la journée et, si on le souhaite, comparer son total avec celui de ses amis.

**État du projet** — Idée et spécifications. Le développement commencera lors d’une prochaine session avec Codex. La première montre visée est la **Garmin Venu 3**. À terme, les utilisateurs pourront installer l’application sur les modèles Connect IQ dont la compatibilité aura été vérifiée.

## Utilisation envisagée

1. Toucher **+** pour ajouter une unité. **Annuler** corrige la dernière saisie du jour.
2. Consulter le total du jour, même sans téléphone. Le compteur repart à zéro à minuit, heure locale.
3. Pour partager son total, associer sa montre à un compte et transmettre un code d’invitation à un ami.
4. Après acceptation des deux côtés, chacun voit le total du jour de l’autre et l’heure de la dernière synchronisation. Chacun peut arrêter le partage à tout moment.

Le mode individuel fonctionne sans compte. Le classement entre amis est une option pour plus tard.

## Reprendre avec Codex

Lire la [spécification du MVP](SPEC.md), puis suivre le [plan d’implémentation](NEXT_STEPS.md). Commencer par tester le compteur hors ligne sur Venu 3. Les choix de backend et d’authentification restent ouverts.

## Références Garmin

- [Démarrer avec Connect IQ](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)
- [Soumettre une application Connect IQ](https://developer.garmin.com/connect-iq/submit-an-app/)
