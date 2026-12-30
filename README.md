# Compteur

Application Connect IQ en français pour compter manuellement ses flatulences sur **Garmin Venu 3**. La première version fonctionne hors ligne, sans compte ni téléphone. Le partage entre amis est prévu dans une mise à jour.

## Sur la montre

- Toucher la mascotte chocolat sur le **+** ou sur son visage pour ajouter une unité. Elle rebondit, fait un clin d’œil et laisse échapper un petit nuage caramel. Une courte vibration et un bip intégré de la montre confirment l’ajout. Le son reste coupé si les tonalités de la montre sont désactivées ou si le mode **Ne pas déranger** est actif.
- Toucher **Annuler** pour retirer une unité. La commande s’estompe à zéro.
- Retrouver le total après fermeture. À minuit local, le compteur du nouveau jour démarre à zéro.

## Essais du prototype

La Venu 3 peut ignorer les [sons personnalisés malgré la compatibilité annoncée](https://forums.garmin.com/developer/connect-iq/i/bug-reports/attention-playtone-not-fully-suported-on-venu-3). Le bouton **+** utilise donc la tonalité Garmin `TONE_LOUD_BEEP`. Pour l’essai sur montre, commencer à faible volume avec les tonalités système activées. Vérifier qu’un ajout produit un bip puis que **Annuler** reste silencieux. Répéter en mode **Ne pas déranger** pour vérifier que l’ajout reste possible en silence.

Compilation vérifiée avec Java 25 et le SDK Connect IQ 9.3.1 sur le simulateur Venu 3. Les quatre tests Monkey C couvrent les corrections et la réouverture, le changement de date, les zones tactiles et les ajouts répétés. Sur la montre physique, vérifier le son du **+** en mode normal et silencieux, le ressenti de la vibration, la fluidité du nuage et la persistance après redémarrage.

## Lancer le prototype sous Windows

1. Installer [les outils Garmin](https://developer.garmin.com/connect-iq/sdk/), sélectionner le SDK actif et télécharger le profil **Venu 3** dans SDK Manager. Installer l’extension **Monkey C** de Garmin dans VS Code.
2. Ouvrir ce dossier dans VS Code. Exécuter **Monkey C: Verify Installation** depuis la palette de commandes. Configurer une clé développeur privée hors du dépôt avec **Monkey C: Generate a Developer Key** si nécessaire. Conserver la clé pour les futures mises à jour.
3. Ouvrir `source/CompteurApp.mc`, lancer avec **Ctrl + F5** et sélectionner **venu3**. Pour les tests automatisés, lancer **Monkey C: Run Tests** dans la palette sur le même produit.
4. Essayer **+**, **+**, **Annuler**, fermer et rouvrir. On doit retrouver **1**. Tester aussi la vibration sur la montre physique.

### Compilation en ligne de commande

Dans PowerShell à la racine du projet, adapter le chemin de la clé privée. Les commandes suivantes produisent un programme de test local.

```powershell
$sdk = (Get-Content -Raw "$env:APPDATA\Garmin\ConnectIQ\current-sdk.cfg").Trim()
$keyPath = "$env:USERPROFILE\GarminKeys\developer_key.der"
New-Item -ItemType Directory -Force -Path bin | Out-Null
& "$sdk\bin\monkeyc.bat" -f monkey.jungle -d venu3 -y $keyPath -o bin/Compteur.prg -w
```

Pour une installation manuelle, après compilation réussie, copier `bin/Compteur.prg` dans `GARMIN/APPS` sur la montre connectée par USB, puis déconnecter la montre et ouvrir **Compteur**. Garder les fichiers de signature sur le PC.

## Suivi du projet

Le [plan de livraison](NEXT_STEPS.md) détaille les essais à effectuer et la soumission au Store. La [spécification](SPEC.md) sépare le compteur individuel de la future version sociale. Supabase est exclu.

## Références Garmin

- [Démarrer avec Connect IQ](https://developer.garmin.com/connect-iq/connect-iq-basics/getting-started/)
- [Soumettre une application Connect IQ](https://developer.garmin.com/connect-iq/submit-an-app/)
