# P’tit Prout

**P’tit Prout** est une application gratuite en français pour compter manuellement ses flatulences sur une montre Connect IQ. Le compteur fonctionne hors ligne, sans compte dans l’application. La première version est individuelle.

[![Écran du compteur sur Venu 3S](store/visuels/annuler-venu3s.png)](store/FICHE.md)

[Présentation](store/FICHE.md) · [Confidentialité](CONFIDENTIALITE.md) · [Assistance publique](https://github.com/RavenJB/garmin-social-counter/issues) · [Dossier de publication](store/PUBLICATION.md)

## Montres ciblées

Le manifeste cible les Venu 3 et 3S, les Venu 4 de 41 et 45 mm et les vívoactive 5 et 6. Les deux tailles d’écran tactiles sont prises en charge (390 et 454 pixels). La Venu 3 est la première montre utilisée pour les essais physiques.

## Sur la montre

- Toucher la mascotte chocolat sur le **+** ou sur son visage pour ajouter une unité. Elle rebondit, fait un clin d’œil et laisse échapper un petit nuage caramel. Une courte vibration et un bip intégré de la montre confirment l’ajout. Le son reste coupé si les tonalités de la montre sont désactivées ou si le mode **Ne pas déranger** est actif.
- Toucher **Annuler** pour retirer une unité. La commande s’estompe à zéro.
- Retrouver le total après fermeture. À minuit local, le compteur du nouveau jour démarre à zéro.

## Essais du prototype

La Venu 3 peut ignorer les [sons personnalisés malgré la compatibilité annoncée](https://forums.garmin.com/developer/connect-iq/i/bug-reports/attention-playtone-not-fully-suported-on-venu-3). Le bouton **+** utilise donc la tonalité Garmin `TONE_LOUD_BEEP`. Sur une Venu 3 physique, un appui sur **+** a bien produit le bip et la vibration avec la version `6f03c8d`.

Compilation vérifiée avec Java 25 et le SDK Connect IQ 9.3.1 sur les six profils du simulateur. Les quatre tests Monkey C passent sur chaque profil. Ils couvrent les corrections et la réouverture, le changement de date, les zones tactiles et les ajouts répétés. Le testeur a confirmé le bon fonctionnement du prototype **Compteur** sur sa Venu 3. Le [dernier contrôle de la version candidate](store/PUBLICATION.md) reste à réaliser sur montre.

## Lancer le prototype sous Windows

1. Installer [les outils Garmin](https://developer.garmin.com/connect-iq/sdk/), sélectionner le SDK actif et télécharger les profils du manifeste dans SDK Manager. Installer l’extension **Monkey C** de Garmin dans VS Code.
2. Ouvrir ce dossier dans VS Code. Exécuter **Monkey C: Verify Installation** depuis la palette de commandes. Pour les essais, choisir une clé de test privée hors du dépôt. Réserver la clé de publication aux versions destinées au Store.
3. Ouvrir `source/CompteurApp.mc`, lancer avec **Ctrl + F5** et sélectionner **venu3**. Pour les tests automatisés, lancer **Monkey C: Run Tests** dans la palette sur le même produit.
4. Essayer **+**, **+**, **Annuler**, fermer et rouvrir. On doit retrouver **1**. Tester aussi la vibration sur la montre physique.

### Compilation en ligne de commande

Dans PowerShell à la racine du projet, adapter le chemin de la clé privée. Les commandes suivantes produisent un programme de test local.

```powershell
$sdk = (Get-Content -Raw "$env:APPDATA\Garmin\ConnectIQ\current-sdk.cfg").Trim()
$keyPath = "$env:USERPROFILE\GarminKeys\simulation\developer_key.der"
if (!(Test-Path -LiteralPath $keyPath)) { throw "Indiquer le chemin de la clé de test" }
New-Item -ItemType Directory -Force -Path bin | Out-Null
& "$sdk\bin\monkeyc.bat" -f monkey.jungle -d venu3 -y $keyPath -o bin/PtitProut-venu3.prg -w
```

Pour une installation manuelle, après compilation réussie, copier `bin/PtitProut-venu3.prg` dans `GARMIN/APPS` sur la montre connectée par USB, puis déconnecter la montre et ouvrir **P’tit Prout**. Garder les fichiers de signature sur le PC.

## Suivi du projet

Le [plan de livraison](NEXT_STEPS.md) détaille les essais à effectuer et la soumission au Store. La [spécification](SPEC.md) sépare le compteur individuel de la future version sociale. Supabase est exclu.

## Références Garmin

- [Démarrer avec Connect IQ](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)
- [Soumettre une application Connect IQ](https://developer.garmin.com/connect-iq/submit-an-app/)
