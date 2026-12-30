# De la première saisie à la publication sur Connect IQ

**Version 1.0** — **P’tit Prout**, compteur individuel gratuit et hors ligne par Raven. Voir la [fiche française](store/FICHE.md) et les [profils de montres ciblés](store/PUBLICATION.md). Les étapes 1 à 3 mènent directement aux essais de l’étape 4, puis à la livraison et au suivi. Les fonctions sociales seront développées après cette première publication.

## 0. Choix validés

- [x] Cible Garmin Venu 3, disponible pour les essais physiques. Nom retenu **P’tit Prout**, palette chocolat et textes français.
- [x] Grand **+** tactile, **Annuler** séparé, vibration et animation humoristique à l’ajout.
- [x] Usage hors ligne sans compte. Stockage local uniquement pour la première version. Supabase exclu. Hébergement du partage à décider ultérieurement.

## 1. Obtenir une application qui démarre

Java 25 et SDK Connect IQ 9.3.1. Le paquet signé couvre six profils. Les quatre tests passent pour chaque profil, soit 24 essais réussis. Le libellé **Annuler** a été contrôlé sur les deux formats d’écran. Le bip intégré et la vibration à l’ajout ont été confirmés sur une Venu 3 physique avec la version `6f03c8d`.

- [ ] Vérifier Java, VS Code, l’extension Monkey C, le SDK Manager, le SDK actif et le profil `venu3`. Relever les versions qui fonctionnent.
- [x] Conserver la clé de signature hors du dépôt et exclure les fichiers privés du suivi Git.
- [ ] Sauvegarder la clé privée sur un second support chiffré avant la première soumission.
- [x] Créer la Watch App, fixer son identifiant, déclarer les profils dans le manifeste, créer les ressources et les textes traduisibles. Limiter les permissions au besoin de l’étape.
- [ ] Documenter les commandes Windows de compilation, de lancement et de test. Vérifier le lancement dans le simulateur et le retour à l’écran de la montre.

**Validation** — Depuis une copie propre, une personne disposant du SDK et de sa clé peut compiler et ouvrir l’application sur le simulateur Venu 3.

## 2. Compter en un geste

- [x] Dessiner l’écran circulaire de 390 × 390 et 454 × 454 pixels. Afficher la date locale, le total lisible, une grande cible **+** et une zone **Annuler** séparée.
- [x] Séparer les gestes, le calcul et l’affichage. Prévenir le double comptage d’un même geste. Conserver deux pressions volontaires distinctes. Désactiver l’annulation à zéro.
- [ ] Tester le retour arrière, les bords de l’écran, les grands nombres, le contraste, les accents et le retour visuel ou haptique retenu.

**Validation** — Deux ajouts et une annulation donnent **1**. Une pression en dehors des commandes laisse le total intact.

## 3. Préserver le compteur hors ligne

- [ ] Enregistrer l’état versionné avec Application.Storage avant de confirmer l’ajout. Prévoir la récupération après interruption, les migrations et une erreur visible si l’écriture échoue.
- [ ] Tester sur montre le passage à minuit pendant l’utilisation ou après fermeture. Vérifier les changements d’heure et de fuseau avec deux dates mémorisées.
- [ ] Mesurer l’espace occupé et tester une mise à jour sans perte de total.
- [x] Installer le prototype **Compteur** sur Venu 3 et recueillir le retour global du testeur. Le fonctionnement est confirmé.
- [ ] Rejouer le [parcours rapide sur la version candidate](store/PUBLICATION.md) et noter les résultats par scénario.

**Jalon v0.1.0** — En mode avion, faire **+**, **+**, **Annuler**, fermer et rouvrir. Retrouver **1**, puis **0** au nouveau jour local. Noter séparément les résultats sur simulateur et sur montre.

## 4. Préparer la bêta et la confidentialité

- [x] Préparer la [notice de confidentialité](CONFIDENTIALITE.md) et les liens d’assistance.
- [ ] Tester le contact privé et l’effacement sur montre après désinstallation. Relire la notice avant diffusion.
- [ ] Reprendre les [tests d’acceptation](SPEC.md#critères-de-réussite) sur simulateur et montre réelle. Mesurer mémoire, autonomie et temps de réponse. Tester installation propre, mise à niveau, Bluetooth coupé, téléphone indisponible et réinstallation.
- [ ] Étendre si possible les essais physiques à un cadran de 390 px. Collecter les anomalies avec version, contexte et étapes de reproduction. Corriger les défauts bloquants et rejouer les tests.
- [ ] Restreindre le manifeste aux modèles validés et revoir les permissions.

**Validation** — Les scénarios critiques passent sur la cible. Les limites connues sont documentées et les actions de confidentialité sont utilisables de bout en bout.

## 5. Livrer à Garmin

- [x] Préparer le nom, les textes français, les icônes et les captures dans la [fiche du Store](store/FICHE.md).
- [ ] Vérifier la disponibilité du nom et les droits sur les visuels dans le portail.
- [ ] Figer la version candidate, compiler depuis un commit identifié et exporter le paquet signé **.iq** avec **Monkey C: Export Project**. Contrôler les produits et langues, puis refaire le parcours critique avec la version candidate.
- [ ] Après validation du propriétaire, utiliser son compte développeur Garmin. Lui laisser accepter les conditions requises. Téléverser le paquet sur le Connect IQ Store, compléter la fiche, vérifier l’aperçu.
- [ ] Confirmer la soumission et conserver le numéro ou le lien de suivi. Traiter les retours de Garmin, corriger, retester et soumettre une nouvelle version si nécessaire.

**Livraison à Garmin** — Le portail confirme la réception du paquet et de la fiche pour examen. Garmin décide de l’approbation et de la disponibilité en boutique.

## 6. Vérifier la sortie et assurer le suivi

- [ ] Après approbation, installer depuis la fiche publique, refaire le test du compteur hors ligne, puis ajouter le lien du Store au README. Étiqueter le commit livré `v1.0.0`.
- [ ] Surveiller les erreurs et les demandes d’assistance. Préparer une version corrective si nécessaire.

## Mise à jour après la v1.0 — Partage facultatif

Reprendre la [spécification sociale](SPEC.md#partage-entre-amis) et avancer dans l’ordre suivant. Avant la diffusion, refaire les essais et la soumission des étapes 4 à 6 en intégrant les nouvelles permissions et la confidentialité du partage.

### A. Tester la synchronisation sans service en ligne

- [ ] Choisir avec le porteur du projet entre les opérations décrites dans la spécification et un envoi du total journalier versionné. Avec une seule montre par compte, privilégier la seconde option pour garder les heures de saisie sur la montre.
- [ ] Définir les exemples de requêtes et réponses. Attribuer une identité stable à chaque modification. Conserver les changements non confirmés sur la montre. Rejeter une ancienne version reçue après une nouvelle.
- [ ] Simuler une coupure, une réponse perdue, un renvoi, des réponses désordonnées, un ajout pendant l’envoi, un refus de session et une reprise après minuit. Limiter le nombre de tentatives et dimensionner les lots.
- [ ] Ajouter la permission de communication au moment du premier essai HTTPS. Vérifier sur montre associée le trajet via Garmin Connect et le téléphone, la taille des réponses et la reprise à l’ouverture. Afficher l’heure de dernière réussite et les changements en attente.

**Validation** — Après coupure et renvoi, le total distant simulé rejoint le total local une seule fois. Un accusé tardif ne peut effacer une nouvelle saisie.

### B. Choisir et protéger le service de partage

- [ ] Comparer une API HTTPS sur un hébergement existant et un service géré autre que Supabase. Évaluer coût mensuel, région, disponibilité, sauvegardes, export, purge et maintenance. Décider du stockage avec le propriétaire du projet avant de déployer.
- [ ] Définir l’association sur téléphone, la récupération d’accès, les sessions expirables et révocables et le remplacement d’une montre. Distinguer code d’association et code d’amitié. Protéger les secrets côté serveur.
- [ ] Prévoir le consentement avant le premier envoi, le devenir du total déjà saisi, la dissociation, l’effacement et l’isolation des comptes. Définir les données conservées, les délais de suppression et le traitement des sauvegardes.
- [ ] Après accord sur l’hébergement, tester en environnement privé avec des profils fictifs. Implémenter les droits par propriétaire, la reprise des envois et la révocation. Limiter les essais de codes et masquer les données privées dans les journaux.

**Validation** — Un utilisateur déconnecté continue de compter. Une montre dissociée perd accès au service et ses opérations ne passent jamais au compte suivant.

### C. Partager entre amis

- [ ] Générer un code temporaire à usage unique, présenter le pseudonyme, demander confirmation des deux côtés et gérer le refus, l’expiration et le retrait. Gérer les demandes croisées et les codes saisis simultanément.
- [ ] Afficher le total, la date locale de l’ami et la dernière mise à jour. Distinguer zéro, absence de données et données anciennes. Prévoir le blocage, la suspension du partage et la suppression du lien.
- [ ] Vérifier chaque consultation côté serveur. Tester avec deux amis et un tiers, puis rompre la relation et rejouer les anciennes demandes. Vérifier que les détails de saisie restent privés.
- [ ] Si le classement est retenu, limiter la comparaison aux amis qui l’acceptent et définir les règles de date et d’égalité. Sinon, le réserver à une version ultérieure.

**Jalon social** — Deux personnes consentantes voient les bons totaux après synchronisation. Les lectures échouent avant accord, après retrait et pour le tiers.

- [ ] Prévoir les règles de modération des pseudonymes, le signalement, la révocation, la purge des comptes et une procédure de restauration. Valider le parcours de test avec deux amis sur montres réelles.

## Travail dans Git

Pour chaque étape, partir de `main` à jour, ouvrir une branche dédiée, faire des commits ciblés et décrire dans la demande de fusion les tests effectués, ceux restant sur montre et les choix à valider. Vérifier les fichiers indexés et utiliser des données fictives. Conserver les clés de signature et les secrets hors du dépôt public.

## Références officielles

- [SDK et outils](https://developer.garmin.com/connect-iq/sdk/)
- [Caractéristiques de la Venu 3](https://developer.garmin.com/connect-iq/articles/device-reference/venu3.html)
- [Règles de validation, contenu et confidentialité](https://developer.garmin.com/connect-iq/articles/app-review-guidelines/Overview.html)
- [Export, soumission et examen](https://developer.garmin.com/connect-iq/submit-an-app/)
