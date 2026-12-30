# Spécification de P’tit Prout

## Version 1.0 — Compteur individuel

**P’tit Prout** est une application gratuite en Monkey C. Les six profils ciblés sont les Venu 3, 3S, 4 (41 et 45 mm) et vívoactive 5 et 6. La Venu 3 sert de référence pour les essais sur montre. L’écran est en français, avec un fond expresso, des chiffres crème et une mascotte marron. Tout le parcours fonctionne sur la montre hors ligne. Le manifeste ne demande aucune permission réseau. Le compteur ne collecte ni position, ni contact, ni donnée de santé Garmin.

### Écran et gestes

- Afficher la date locale en haut, le total au centre, un grand bouton **+** tactile et une commande **Annuler** séparée en bas. Le visage et le **+** de la mascotte forment une seule cible tactile. Le bouton physique de retour garde sa fonction habituelle.
- Ajouter exactement une unité par appui sur **+**. Après écriture réussie, faire vibrer brièvement la montre et faire rebondir la mascotte avec un clin d’œil et un petit nuage caramel pendant environ une demi-seconde. L’animation laisse les commandes accessibles. Un nouvel appui la relance.
- Jouer un bip Garmin prédéfini (`TONE_LOUD_BEEP`) à l’ajout réussi si les tonalités sont activées et que le mode **Ne pas déranger** est inactif. **Annuler** reste silencieux.
- Retirer une unité par appui sur **Annuler**. Autoriser les corrections successives jusqu’à zéro. À zéro, estomper la commande et ignorer tout appui sur celle-ci.
- Conserver le total affiché en cas de stockage plein et indiquer l’échec. Réserver la vibration de confirmation aux ajouts enregistrés.

### Persistance et heure locale

Conserver dans [Application.Storage](https://developer.garmin.com/connect-iq/api-docs/Toybox/Application/Storage.html) les deux dernières dates de saisie et leur total. Le prototype écrit les quatre nombres sous une seule clé, `counter.v1`. Cette limite permet de retrouver la journée précédente après un retour de fuseau. Elle reste à valider sur montre. Les heures de chaque événement ne sont pas conservées.

Lire le calendrier local lors de l’affichage et avant chaque commande. Un jour inconnu commence à zéro. Un changement de mois ou d’année ne demande aucune intervention. Si l’utilisateur revient à une date encore mémorisée, réafficher le total correspondant.

### Critères de réussite

- Hors ligne, deux ajouts et une annulation donnent **1**, y compris après fermeture et réouverture.
- Les appuis rapides sont pris en compte pendant le nuage. Un appui hors cible laisse le total intact.
- À zéro, **Annuler** est inactif. Aucune correction ne vise la veille.
- À minuit, la date et le compteur changent même si l’application est ouverte. Une première saisie après minuit donne **1**.
- Sur la Venu 3 physique, le retour après un ajout est perceptible et discret. L’application reste utilisable après redémarrage de la montre.

## Partage entre amis

Cette mise à jour est prévue après la v1.0. Le partage reste facultatif et désactivé par défaut. Supabase est exclu. La solution d’hébergement sera décidée après la version individuelle. Le service gérera ses propres liens d’amitié. Aucun accès au graphe social Garmin n’est présumé.

### Parcours envisagés pour la version sociale

| Écran | Comportement attendu |
| --- | --- |
| Aujourd’hui | Afficher la date locale, le total en grand, une zone **+** et une commande **Annuler** distincte. Un geste validé produit une seule opération. |
| Synchronisation | Distinguer modifications en attente, dernière réussite et besoin de reconnecter le compte. Toujours permettre la saisie locale. |
| Amis | Afficher le pseudonyme, le total du jour local de chaque ami, la date concernée et la fraîcheur des données. Distinguer un zéro confirmé d’une donnée indisponible. |
| Invitations | Générer ou saisir un code, examiner le pseudonyme de l’autre personne, accepter, refuser ou retirer une demande. |
| Partage | Retirer un ami, suspendre le partage, dissocier la montre ou demander la suppression du compte. Prévoir un parcours sur téléphone pour les actions complexes. |

**Annuler** cible le dernier ajout encore actif du jour sur la montre, même après synchronisation. À zéro, la commande est désactivée. La version sociale prévoit une montre active par compte. Le classement, les notifications et l’historique partagé sont hors du premier essai social.

## Architecture envisagée

- **Montre** — Séparer les vues et les gestes, la logique du compteur, la persistance et la synchronisation. Utiliser [Application.Storage](https://developer.garmin.com/connect-iq/api-docs/Toybox/Application/Storage.html) pour l’état persistant. Vérifier les limites sur la cible avant de dimensionner la file.
- **Téléphone** — Prévoir des requêtes HTTPS asynchrones via [Communications.makeWebRequest](https://developer.garmin.com/connect-iq/api-docs/Toybox/Communications.html) et le téléphone associé avec Garmin Connect. Valider les permissions, les retours d’erreur et le parcours de connexion sur matériel. Déclencher la synchronisation au premier plan, à l’ouverture, après saisie regroupée ou sur demande.
- **Service** — Utiliser un service simulé pour les premiers essais. Supabase est exclu. Pour les échanges entre deux montres, envisager une API HTTPS avec un stockage privé des comptes, des relations et des totaux. Valider le budget, l’hébergement et le besoin de persistance distante avant de choisir une solution.

### Choix à valider avant le premier essai réseau

Avec une seule montre active par compte, on peut conserver les opérations sur la montre et envoyer uniquement le total du jour, sa date et un numéro de révision croissant. Le serveur identifie l’appareil associé, accepte une révision plus récente, acquitte un renvoi identique et ignore une version dépassée. Après une annulation, une révision plus récente peut donc diminuer le total. Lors d’un remplacement de montre, révoquer l’ancienne association et récupérer le dernier état avant de reprendre les envois.

L’autre possibilité, détaillée ci-dessous, consiste à envoyer chaque opération. Choisir un seul protocole à l’étape A du [plan](NEXT_STEPS.md). Adapter alors les données conservées et les tests au protocole choisi.

## Persistance et reprise hors ligne

Conserver localement un état versionné avec le jour courant, le total, les ajouts annulables, la file des opérations en attente et la dernière synchronisation réussie. Isoler les données par profil. Sauvegarder la modification et sa mise en file ensemble avant de confirmer visuellement la saisie. En cas d’échec de stockage, garder le dernier état valide et signaler la saisie non enregistrée.

Chaque opération contient les champs suivants.

| Champ | Rôle |
| --- | --- |
| `operation_id` | Identifiant stable et unique, par exemple identifiant aléatoire d’installation et numéro de séquence persistant. Renouveler l’identifiant d’installation si la séquence est réinitialisée. |
| `kind` | `add` ou `undo`. |
| `target_id` | Pour une annulation, identifiant de l’ajout visé. |
| `occurred_at_utc` | Instant de saisie en UTC. |
| `local_day`, `offset_minutes` | Date civile au format AAAA-MM-JJ et décalage local par rapport à UTC au moment de la saisie. |

1. Envoyer de petits lots ordonnés. Conserver les mêmes identifiants à chaque tentative. Éviter les envois concurrents sur la montre.
2. Le serveur déduit le propriétaire de la session. Imposer une unicité sur le couple propriétaire et identifiant d’opération. Un doublon identique reçoit le même accusé de réception. Rejeter toute réutilisation avec un contenu différent.
3. Appliquer chaque ajout une fois. Autoriser une seule annulation par ajout du même propriétaire et du même jour. Si l’ajout manque encore, différer l’annulation et réessayer après l’ajout. Mettre à jour le total et les opérations acceptées dans la même transaction.
4. Renvoyer les identifiants acceptés et les totaux par date. Retirer uniquement les opérations acquittées. Actualiser le total local en tenant compte des saisies survenues pendant la requête. En cas de coupure, réessayer avec un délai croissant. Conserver les refus définitifs pour résolution avec un message explicite.

En mode individuel, garder les données sur la montre. Lors de l’activation du partage, demander si le total du jour doit être importé. En cas de refus, démarrer le partage le lendemain. Lors d’un changement de compte, empêcher tout transfert automatique de la file précédente.

## Jour local et UTC

Recalculer la date au lancement, au retour au premier plan et avant chaque action. À minuit local, ouvrir le nouveau jour à zéro en conservant les opérations en attente des jours précédents. Une saisie à 23 h 59 envoyée à 00 h 05 reste affectée à la veille. Une annulation reprend la date de l’ajout.

Conserver la date d’origine lors des voyages et changements d’heure. Si une date réapparaît, reprendre son total connu. Pour la vue sociale, utiliser le jour local de chaque auteur. Mémoriser le dernier décalage communiqué, même en l’absence de saisie. Afficher la date et l’heure de mise à jour pour rendre visible un éventuel décalage après un voyage hors ligne.

## Comptes, invitations et droits

Le partage est désactivé par défaut. Envisager une connexion sur téléphone avec validation d’un code temporaire d’association affiché sur la montre. Distinguer ce code du code d’amitié. Lier la session à l’appareil, limiter sa durée, prévoir son renouvellement et sa révocation. Valider le stockage des jetons sur la cible avant de retenir ce mécanisme. Garder les clés privilégiées exclusivement côté serveur.

1. Une personne génère un code aléatoire à usage unique, valable par exemple 15 minutes. Le service conserve son empreinte, limite les essais et permet sa révocation.
2. La seconde saisit le code et confirme la demande après avoir vu le pseudonyme. Le serveur consomme le code de façon atomique et crée une demande en attente. Refuser les auto-invitations et les doublons.
3. L’émetteur confirme l’identité affichée. Les lectures réciproques deviennent possibles uniquement après cette confirmation. Un refus ou une expiration clôt la demande.
4. Chaque membre peut rompre la relation. Dès la révocation côté serveur, refuser toute nouvelle lecture dans les deux sens. Effacer les résultats périmés au prochain contact. Pour la première version sociale, garder les totaux des amis uniquement en mémoire pendant la consultation.

### Données et contrôles côté serveur

| Objet proposé | Données et règles |
| --- | --- |
| Profils et appareils | Identifiant interne, pseudonyme, appareil lié, dernier décalage et dernière synchronisation. Réserver les informations de connexion au propriétaire. |
| Opérations | Ajouts et annulations privés. Seul le service applique les écritures validées pour l’utilisateur connecté. |
| Totaux | Une ligne par propriétaire et date locale. Exposer aux amis autorisés uniquement le pseudonyme, le total courant, la date et l’heure de mise à jour. Le serveur choisit la date consultable. |
| Invitations et amitiés | Conserver les deux participants, le statut et les échéances. Une paire unique quel que soit l’ordre des participants. Vérifier les droits à chaque transition. |

Refuser les accès par défaut. Vérifier l’amitié active à chaque lecture côté serveur. Interdire aux amis l’accès aux événements, aux heures de saisie et à la liste des autres amis.

## Confidentialité et durée de conservation

Limiter la collecte au fonctionnement du compteur et du partage. Exclure les contacts, la localisation GPS et les données de santé Garmin. Écarter les codes, jetons et détails des saisies des journaux techniques. Utiliser des exemples fictifs dans le dépôt et les tests.

Proposition à valider avant le premier essai connecté : accepter jusqu’à sept jours de retard, conserver les identifiants de déduplication pendant toute la fenêtre de reprise et refuser les lots plus anciens avec un message sur la montre. Conserver alors le total local, sans réattribuer les saisies au jour courant. Purger les événements et les totaux expirés. Prévoir la suppression des données locales, des sessions, des relations et des données serveur lors de la suppression du compte.

## Critères de réussite du partage

- Hors ligne, deux ajouts et une annulation donnent **1**, y compris après fermeture et réouverture.
- Une réponse réseau perdue suivie d’un renvoi produit **1** côté serveur. Deux annulations du même ajout ne rendent jamais le total négatif.
- Une synchronisation après minuit met à jour la veille et préserve le total du nouveau jour.
- Une invitation expirée ou déjà consommée échoue. Une demande en attente, un tiers et un ancien ami ne peuvent lire aucun total partagé.
- Deux amis confirmés voient leurs totaux respectifs, avec date et fraîcheur, sans accès aux saisies individuelles.
