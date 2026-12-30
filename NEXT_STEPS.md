# Ordre d’implémentation

## Prochaine session — premier essai hors ligne

1. **Préparer la cible.** Relire la [spécification](SPEC.md), vérifier le SDK Connect IQ et le profil Venu 3, puis lancer une application Monkey C minimale dans le simulateur. Garder les clés de signature et les fichiers de configuration privés hors du dépôt. Prévoir les exclusions Git avant la première compilation.
2. **Construire le compteur.** Afficher la date locale, le total et les commandes **+** et **Annuler**. Isoler la logique de calcul de l’écran pour pouvoir simuler l’heure. Vérifier les pressions rapides, l’annulation répétée et le plancher à zéro.
3. **Rendre les saisies persistantes.** Enregistrer l’état et les opérations identifiées dans le stockage local. Tester la réouverture, minuit, les changements de fuseau, le manque d’espace et la récupération après interruption.

**Premier jalon** — En mode avion, ajouter deux fois, annuler une fois, rouvrir l’application et retrouver **1**. Le lendemain, vérifier que le compteur affiche **0** et que la saisie de la veille conserve sa date.

## Synchronisation et partage

4. **Simuler les échanges.** Définir les lots, les accusés de réception et les erreurs avec un service factice. Rejouer un lot après perte de réponse, différer une annulation arrivée en premier et saisir pendant une requête.
5. **Valider le trajet montre–téléphone.** Tester HTTPS sur une Venu 3 associée, la perte de connexion, la reprise au premier plan et les limites de taille des réponses. Mesurer la mémoire consommée par une semaine de saisies avant de fixer la limite hors ligne.
6. **Choisir le backend et l’authentification.** Évaluer Supabase, le parcours d’association sur téléphone, la conservation des jetons et la suppression de compte. Décider du budget et de l’hébergement avant de provisionner un service. Tester l’expiration de session et le changement de compte.
7. **Synchroniser les données personnelles.** Implémenter les contraintes d’unicité, le traitement transactionnel, les droits par propriétaire et la purge. Vérifier que les totaux convergent après une reconnexion, y compris après minuit.
8. **Ajouter les amis.** Développer les codes à usage unique et l’acceptation mutuelle, puis la lecture des totaux. Tester avec deux amis et un tiers. Vérifier les refus avant confirmation, après révocation et lors du rejeu d’un code.

## Avant diffusion

9. **Tester sur montre réelle.** Repasser les [critères de réussite](SPEC.md#critères-de-réussite), vérifier la lisibilité, les gestes, l’autonomie et les informations de confidentialité. Documenter les modèles effectivement testés. Préparer la [soumission Garmin](https://developer.garmin.com/connect-iq/submit-an-app/) lorsque la diffusion sera décidée.
10. **Évaluer le classement facultatif.** Après validation du MVP, envisager une vue triée réservée aux amis volontaires. Définir le traitement des fuseaux horaires et des totaux périmés avant de comparer les scores.

## Versionnement

Partir de `main` pour chaque étape, travailler sur une branche courte et faire des commits ciblés. Décrire le scénario vérifié dans la demande de fusion. Vérifier les fichiers indexés avant chaque publication, en particulier les clés, les jetons et les données de test. Utiliser uniquement des données fictives dans les exemples publics.
