# Préparer la première soumission de P’tit Prout

La [fiche française](FICHE.md) contient les textes et les quatre visuels. La [notice de confidentialité](../CONFIDENTIALITE.md) décrit le stockage du compteur. Le paquet signé reste local pendant les essais. L’envoi à Garmin dépend de la validation de Raven.

## Paramètres du portail

| Champ | Valeur proposée |
| --- | --- |
| Nom sur la montre et le Store | P’tit Prout |
| Auteur affiché | Raven |
| Type | Application de montre, Watch App |
| Version | 1.0.0 |
| Tarif | Gratuite, sans achat intégré ni publicité |
| Langue | Français |
| Permissions demandées | Aucune |
| Assistance publique | https://github.com/RavenJB/garmin-social-counter/issues |
| Confidentialité | [Notice française](https://github.com/RavenJB/garmin-social-counter/blob/release/fiche-connect-iq/CONFIDENTIALITE.md). Vérifier l’adresse publique avant de la saisir et privilégier le lien vers `main` après fusion. |
| Contact privé | Configurer une adresse de réception dans le profil Garmin et tester **Contacter le développeur** depuis la fiche. |

Le compte et la clé sont deux choses distinctes. Le propriétaire du projet doit se connecter à Garmin, finaliser son profil développeur et accepter les conditions du portail. Vérifier la disponibilité du nom et du pseudonyme. Garder les coordonnées de réception dans le portail.

## Appareils du paquet

| Cible | Écran rond | Vérifications |
| --- | --- | --- |
| Venu 3 | 454 px | Simulateur, capture et confirmation du bip et de la vibration sur le prototype physique |
| Venu 3S | 390 px | Simulateur et capture |
| Venu 4, 41 mm | 390 px | Simulateur |
| Venu 4, 45 mm | 454 px | Simulateur. Le SDK associe aussi la D2 Air X15 à ce profil. |
| vívoactive 5 | 390 px | Simulateur |
| vívoactive 6 | 390 px | Simulateur |

Les six profils du SDK génèrent sept binaires. Avant de valider la fiche, contrôler les noms listés par le portail et la couverture réelle des essais. Le SDK a exécuté quatre tests par profil sur les corrections, la réouverture, les changements de date et de fuseau, les zones tactiles et les ajouts répétés. Sur le cadran de 390 px, vérifier en particulier que l’espace entre **+** et **Annuler** est inactif.

## Résultat sur Venu 3 et dernier contrôle avant soumission

**Prototype Compteur** — Le testeur confirme que tout fonctionne sur sa Venu 3. Le bip et la vibration ont également été confirmés sur ce modèle. Le retour porte sur l’ensemble de l’essai. Les cas ci-dessous permettent de contrôler séparément la version candidate.

**Version candidate P’tit Prout** — Le fichier USB `bin/store/PtitProut.prg` est identique octet pour octet au binaire Venu 3 de `bin/store/PtitProut.iq`. Le nouveau nom et les zones tactiles font partie de cette version. Noter le total du prototype avant de changer de version, car la clé de signature a changé. Garder le fichier `.iq` pour le portail Garmin.

- [x] Essai physique du prototype sur Venu 3 et confirmation du fonctionnement général.
- [ ] Sur **P’tit Prout**, vérifier le nom dans la liste des applications. Faire deux ajouts et une annulation, puis rouvrir dans la même journée. Le total doit avoir augmenté d’une unité. Confirmer le bip et la vibration.
- [ ] Relever le modèle, la version du micrologiciel et les résultats des cas restants sur la version candidate.

- [ ] En partant du total N, sans téléphone, faire **+**, **+**, **Annuler**. Retrouver N + 1 après fermeture puis après redémarrage de la montre dans la même journée.
- [ ] Vérifier le zéro de la nouvelle date locale après minuit, application ouverte puis rouverte. Tester le premier ajout du jour et son annulation.
- [ ] Vérifier le bip sur **+**, le silence sur **Annuler** et l’absence de bip en mode **Ne pas déranger**. Vérifier la vibration et les appuis rapides.
- [ ] Tester sur une installation d’essai la désinstallation suivie d’une réinstallation. Vérifier que le compteur repart à zéro. Préserver les données de l’essai en cours jusqu’à la fin des tests de persistance.
- [ ] Contrôler le retour à l’écran de la montre, les textes accentués, les totaux longs et la consommation d’énergie. Obtenir si possible un essai sur une petite montre de 390 px.

## Signature et export local

Le code de la version candidate correspond au commit `c2f479e`. La clé de publication au format DER doit rester hors du dépôt. La conserver pour chaque mise à jour et sauvegarder une copie chiffrée sur un deuxième support privé. Une fois la première version soumise, conserver le même identifiant du manifeste et la même clé. Le fichier destiné à Garmin est le **.iq**. Garder la clé privée sur les supports protégés.

Dans VS Code, renseigner **Monkey C: Developer Key Path** puis lancer **Monkey C: Export Project**. Pour reproduire la compilation sous Windows à la racine du dépôt, avec les six profils déjà installés et Java accessible dans le PATH, utiliser PowerShell.

```powershell
$sdk = (Get-Content -Raw "$env:APPDATA\Garmin\ConnectIQ\current-sdk.cfg").Trim()
$keyPath = Join-Path $env:USERPROFILE 'GarminKeys\PtitProut\developer_key.der'
if (!(Test-Path -LiteralPath $keyPath)) { throw "Clé de publication introuvable" }
New-Item -ItemType Directory -Force -Path bin/store | Out-Null
& "$sdk\bin\monkeyc.bat" -e -r -w -l 2 -f monkey.jungle -y $keyPath -o bin/store/PtitProut.iq
if ($LASTEXITCODE -ne 0) { throw "Échec de compilation" }
Get-FileHash bin/store/PtitProut.iq -Algorithm SHA256
```

Conserver le commit et l’empreinte du paquet remis à Garmin avec les notes de livraison privées. Le prototype USB est signé avec une clé d’essai distincte. Terminer ses tests avant de le remplacer. Vérifier la migration séparément, sans présumer que les données du prototype seront reprises par le Store.

## Soumission après accord

1. Vérifier le nom, les droits sur les visuels, la notice publique, les tonalités et les modèles retenus. Relire la fiche, y compris les écrans de démonstration. La description doit correspondre aux fonctions livrées.
2. Charger uniquement le fichier signé `.iq` sur le portail après autorisation. Vérifier les modèles détectés et les champs obligatoires, ajouter l’icône et les captures, copier la description et les nouveautés.
3. Vérifier l’aperçu en français et le contact privé avant de confirmer l’envoi à Garmin. Conserver la référence de soumission et le lien de la fiche pour le suivi.

### Note pour la personne qui examine l’application

Ouvrir P’tit Prout en français. Toucher la mascotte deux fois et sélectionner **Annuler** une fois. Le total augmente d’une unité. Quitter puis rouvrir l’application le même jour pour retrouver le résultat. Cette application humoristique fonctionne par saisie manuelle, sans inscription, connexion réseau ni finalité médicale.

### Sources Garmin

- [Clé de signature et mises à jour](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)
- [Tailles des icônes et conseils graphiques](https://developer.garmin.com/brand-guidelines/connect-iq/)
- [Appareils et dimensions](https://developer.garmin.com/connect-iq/device-reference/)
- [Évaluation du contenu et confidentialité](https://developer.garmin.com/connect-iq/articles/app-review-guidelines/Overview.html)
- [Export et soumission](https://developer.garmin.com/connect-iq/submit-an-app/)
