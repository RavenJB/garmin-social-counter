# De la première saisie à la publication sur Connect IQ

**Cible initiale** — Application de montre en Monkey C sur Venu 3. La [spécification](SPEC.md) décrit les parcours. Ce plan précise dans quel ordre les construire et comment décider qu’une étape est terminée.

**Décision prise** — Supabase est exclu. Les étapes 1 à 3 fonctionnent sur la montre seule. Les premiers tests réseau utiliseront des données fictives et un service simulé. Le choix éventuel d’un hébergement, l’ouverture d’un compte et la soumission à Garmin feront l’objet de décisions explicites.

## 0. Valider l’expérience

- [ ] Choisir le nom affiché, le ton, les langues, le geste d’ajout, la correction et le retour discret après saisie.
- [ ] Confirmer les montres disponibles pour les essais et le périmètre de la première publication. La cible proposée inclut le partage privé entre amis. Le classement reste facultatif.
- [ ] Décider où gérer les invitations, comment récupérer son compte et quel budget réserver au partage. Confirmer si un autre stockage distant est acceptable.
- [ ] Vérifier tôt les règles de contenu du Store. Préparer une description factuelle du compteur manuel et des visuels adaptés à tous les publics. Éviter les promesses médicales.

**Validation** — Un scénario d’usage sur la montre et un scénario entre deux amis sont approuvés. Inscrire les réponses aux questions de cadrage dans la spécification.

## 1. Obtenir une application qui démarre

- [ ] Vérifier Java, VS Code, l’extension Monkey C, le SDK Manager, le SDK actif et le profil `venu3`. Relever les versions qui fonctionnent.
- [ ] Exclure du suivi Git les clés, chemins personnels, sorties de compilation, données locales et fichiers de secrets. Générer la clé développeur hors du dépôt et organiser sa sauvegarde privée.
- [ ] Créer la Watch App, fixer son identifiant, déclarer la Venu 3 dans le manifeste, créer les ressources et les textes traduisibles. Limiter les permissions au besoin de l’étape.
- [ ] Documenter les commandes Windows de compilation, de lancement et de test. Vérifier le lancement dans le simulateur et le retour à l’écran de la montre.

**Validation** — Depuis une copie propre, une personne disposant du SDK et de sa clé peut compiler et ouvrir l’application sur le simulateur Venu 3.

## 2. Compter en un geste

- [ ] Dessiner l’écran circulaire de 454 × 454 pixels. Afficher la date locale, le total lisible, une grande cible **+** et une zone **Annuler** séparée.
- [ ] Séparer les gestes, le calcul et l’affichage. Prévenir le double comptage d’un même geste. Conserver deux pressions volontaires distinctes. Désactiver l’annulation à zéro.
- [ ] Tester le retour arrière, les bords de l’écran, les grands nombres, le contraste, les accents et le retour visuel ou haptique retenu.

**Validation** — Deux ajouts et une annulation donnent **1**. Une pression en dehors des commandes laisse le total intact.

## 3. Préserver le compteur hors ligne

- [ ] Enregistrer l’état versionné avec Application.Storage avant de confirmer l’ajout. Prévoir la récupération après interruption, les migrations et une erreur visible si l’écriture échoue.
- [ ] Injecter une horloge de test. Gérer minuit pendant l’utilisation ou après fermeture, les changements d’heure et de fuseau, le retour à une date déjà vue et l’annulation limitée au jour actif.
- [ ] Couvrir ces cas par des tests Monkey C. Mesurer l’espace occupé, fixer la rétention et tester une mise à jour sans perte de total.
- [ ] Installer le binaire de test sur une Venu 3. Vérifier la réouverture, le redémarrage, la saisie rapide et l’usage sans téléphone.

**Jalon v0.1.0** — En mode avion, faire **+**, **+**, **Annuler**, fermer et rouvrir. Retrouver **1**, puis **0** au nouveau jour local. Noter séparément les résultats sur simulateur et sur montre.

## 4. Tester la synchronisation sans service en ligne

- [ ] Choisir avec le porteur du projet entre les opérations décrites dans la spécification et un envoi du total journalier versionné. Avec une seule montre par compte, privilégier la seconde option pour garder les heures de saisie sur la montre.
- [ ] Définir les exemples de requêtes et réponses. Attribuer une identité stable à chaque modification. Conserver les changements non confirmés sur la montre. Rejeter une ancienne version reçue après une nouvelle.
- [ ] Simuler une coupure, une réponse perdue, un renvoi, des réponses désordonnées, un ajout pendant l’envoi, un refus de session et une reprise après minuit. Limiter le nombre de tentatives et dimensionner les lots.
- [ ] Ajouter la permission de communication au moment du premier essai HTTPS. Vérifier sur montre associée le trajet via Garmin Connect et le téléphone, la taille des réponses et la reprise à l’ouverture. Afficher l’heure de dernière réussite et les changements en attente.

**Validation** — Après coupure et renvoi, le total distant simulé rejoint le total local une seule fois. Un accusé tardif ne peut effacer une nouvelle saisie.

## 5. Choisir et protéger le service de partage

- [ ] Comparer une API HTTPS sur un hébergement existant et un service géré autre que Supabase. Évaluer coût mensuel, région, disponibilité, sauvegardes, export, purge et maintenance. Décider du stockage avec le propriétaire du projet avant de déployer.
- [ ] Définir l’association sur téléphone, la récupération d’accès, les sessions expirables et révocables et le remplacement d’une montre. Distinguer code d’association et code d’amitié. Protéger les secrets côté serveur.
- [ ] Prévoir le consentement avant le premier envoi, le devenir du total déjà saisi, la dissociation, l’effacement et l’isolation des comptes. Définir les données conservées, les délais de suppression et le traitement des sauvegardes.
- [ ] Après accord sur l’hébergement, tester en environnement privé avec des profils fictifs. Implémenter les droits par propriétaire, la reprise des envois et la révocation. Limiter les essais de codes et masquer les données privées dans les journaux.

**Validation** — Un utilisateur déconnecté continue de compter. Une montre dissociée perd accès au service et ses opérations ne passent jamais au compte suivant.

## 6. Partager entre amis

- [ ] Générer un code temporaire à usage unique, présenter le pseudonyme, demander confirmation des deux côtés et gérer le refus, l’expiration et le retrait. Gérer les demandes croisées et les codes saisis simultanément.
- [ ] Afficher le total, la date locale de l’ami et la dernière mise à jour. Distinguer zéro, absence de données et données anciennes. Prévoir le blocage, la suspension du partage et la suppression du lien.
- [ ] Vérifier chaque consultation côté serveur. Tester avec deux amis et un tiers, puis rompre la relation et rejouer les anciennes demandes. Vérifier que les détails de saisie restent privés.
- [ ] Si le classement est retenu, limiter la comparaison aux amis qui l’acceptent et définir les règles de date et d’égalité. Sinon, le réserver à une version ultérieure.

**Jalon v0.2.0** — Deux personnes consentantes voient les bons totaux après synchronisation. Les lectures échouent avant accord, après retrait et pour le tiers.

## 7. Préparer la bêta et la confidentialité

- [ ] Écrire une notice publique de confidentialité compréhensible, les conditions d’usage, le contact d’assistance et la procédure d’effacement. Vérifier les règles Garmin applicables au contenu partagé, dont les pseudonymes, et prévoir signalement, modération et retrait des contenus litigieux.
- [ ] Reprendre les [tests d’acceptation](SPEC.md#critères-de-réussite) sur simulateur et montre réelle. Mesurer mémoire, autonomie et temps de réponse. Tester installation propre, mise à niveau, Bluetooth coupé, téléphone indisponible, arrêt du service et suppression du compte.
- [ ] Faire tester par deux personnes avec leurs appareils compatibles. Choisir l’installation directe ou une bêta Connect IQ après accord. Collecter les anomalies avec version, contexte et étapes de reproduction. Corriger les défauts bloquants et rejouer les tests.
- [ ] Restreindre le manifeste aux modèles validés et revoir les permissions. Vérifier la disponibilité du service et tester une restauration avant d’ouvrir le partage au public.

**Validation** — Les scénarios critiques passent sur la cible. Les limites connues sont documentées et les actions de confidentialité sont utilisables de bout en bout.

## 8. Livrer à Garmin

- [ ] Choisir le nom définitif et vérifier les droits sur le nom et les visuels. Préparer l’icône, les captures avec données fictives, les descriptions localisées, les prérequis, le support, la confidentialité et les notes de version. Revoir les règles en vigueur le jour du dépôt.
- [ ] Figer la version candidate, compiler depuis un commit identifié et exporter le paquet signé **.iq** avec **Monkey C: Export Project**. Contrôler les produits et langues, puis refaire le parcours critique avec la version candidate.
- [ ] Après validation du propriétaire, utiliser son compte développeur Garmin. Lui laisser accepter les conditions requises. Téléverser le paquet sur le Connect IQ Store, compléter la fiche, vérifier l’aperçu et fournir un parcours de test du partage au réviseur par un canal privé.
- [ ] Confirmer la soumission et conserver le numéro ou le lien de suivi. Traiter les retours de Garmin, corriger, retester et soumettre une nouvelle version si nécessaire.

**Livraison à Garmin** — Le portail confirme la réception du paquet et de la fiche pour examen. Garmin décide de l’approbation et de la disponibilité en boutique.

## 9. Vérifier la sortie et assurer le suivi

- [ ] Après approbation, installer depuis la fiche publique, refaire le test hors ligne et le test à deux, puis ajouter le lien du Store au README. Étiqueter le commit livré `v1.0.0`.
- [ ] Surveiller les erreurs, les coûts du service et les demandes d’assistance. Préparer une version corrective si nécessaire et conserver la compatibilité avec les montres qui se synchronisent tardivement.

## Travail dans Git

Pour chaque étape, partir de `main` à jour, ouvrir une branche dédiée, faire des commits ciblés et décrire dans la demande de fusion les tests effectués, ceux restant sur montre et les choix à valider. Vérifier les fichiers indexés et utiliser des données fictives. Conserver les clés de signature et les secrets hors du dépôt public.

## Références officielles

- [SDK et outils](https://developer.garmin.com/connect-iq/sdk/)
- [Caractéristiques de la Venu 3](https://developer.garmin.com/connect-iq/articles/device-reference/venu3.html)
- [Règles de validation, contenu et confidentialité](https://developer.garmin.com/connect-iq/articles/app-review-guidelines/Overview.html)
- [Export, soumission et examen](https://developer.garmin.com/connect-iq/submit-an-app/)
