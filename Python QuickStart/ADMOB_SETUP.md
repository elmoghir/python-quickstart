# Configuration AdMob

Ce document explique comment configurer AdMob dans l'application Python QuickStart.

## Étapes de Configuration

### 1. Créer un compte AdMob

1. Allez sur https://admob.google.com/
2. Créez un compte ou connectez-vous avec votre compte Google
3. Ajoutez votre application iOS dans la console AdMob

### 2. Obtenir votre App ID

1. Dans la console AdMob, sélectionnez votre application
2. Notez l'**App ID** (format: `ca-app-pub-XXXXXXXXXXXXXXXX~XXXXXXXXXX`)
3. Mettez à jour les Build Settings avec votre App ID réel :
   - Dans Xcode, sélectionnez le projet "Python QuickStart"
   - Allez dans **Build Settings**
   - Recherchez "Info.plist Values"
   - Ajoutez une nouvelle clé : `GADApplicationIdentifier` avec la valeur de votre App ID
   - OU créez un fichier Info.plist manuel (voir ci-dessous)

### 3. Créer les Ad Units

Créez trois types d'annonces dans la console AdMob :

#### a) Interstitial Ad
- Type : **Interstitial**
- Nom : "Python QuickStart - Interstitial"
- Notez l'**Ad Unit ID** (format: `ca-app-pub-XXXXXXXXXXXXXXXX/XXXXXXXXXX`)

#### b) Rewarded Ad
- Type : **Rewarded**
- Nom : "Python QuickStart - Rewarded"
- Notez l'**Ad Unit ID**

#### c) App Open Ad
- Type : **App Open**
- Nom : "Python QuickStart - App Open"
- Notez l'**Ad Unit ID**

### 4. Mettre à jour les Ad Unit IDs dans le code

Ouvrez `Python QuickStart/Services/AdMobManager.swift` et remplacez les Ad Unit IDs de test :

```swift
// Remplacez ces IDs par vos vrais Ad Unit IDs d'AdMob
private let interstitialAdUnitID = "VOTRE-INTERSTITIAL-AD-UNIT-ID"
private let rewardedAdUnitID = "VOTRE-REWARDED-AD-UNIT-ID"
private let appOpenAdUnitID = "VOTRE-APP-OPEN-AD-UNIT-ID"
```

### 5. Ajouter le SDK Google Mobile Ads

Le projet nécessite le SDK Google Mobile Ads. Vous devez l'ajouter via Swift Package Manager :

1. Dans Xcode, allez dans **File > Add Package Dependencies...**
2. Entrez l'URL : `https://github.com/googleads/swift-package-manager-google-mobile-ads.git`
3. Sélectionnez la version appropriée (recommandé : la dernière version stable)
4. Ajoutez le package au target "Python QuickStart"

### 6. Configuration Info.plist

Puisque le projet utilise `GENERATE_INFOPLIST_FILE = YES`, vous avez deux options :

#### Option A : Ajouter via Build Settings (Recommandé)

1. Dans Xcode, sélectionnez le projet "Python QuickStart"
2. Allez dans **Build Settings** > **Info.plist Values**
3. Ajoutez les clés suivantes :
   - `GADApplicationIdentifier` : Votre App ID AdMob
   - `SKAdNetworkItems` : Array contenant les SKAdNetwork IDs

#### Option B : Créer un Info.plist manuel

1. Créez un fichier `Info.plist` dans le dossier "Python QuickStart"
2. Ajoutez les configurations nécessaires :
   - `GADApplicationIdentifier` : Votre App ID AdMob
   - `SKAdNetworkItems` : Liste complète des SKAdNetwork IDs (voir documentation AdMob pour la liste complète)
3. Dans les Build Settings, désactivez `GENERATE_INFOPLIST_FILE` pour Debug et Release
4. Configurez `INFOPLIST_FILE` pour pointer vers votre Info.plist

**Note** : Pour une liste complète des SKAdNetwork IDs nécessaires, consultez la [documentation AdMob](https://developers.google.com/admob/ios/ios14#skadnetwork).

### 7. Tester avec des annonces de test

Pendant le développement, les Ad Unit IDs de test sont utilisés. Ils affichent automatiquement des annonces de test.

**Important** : Avant de publier votre application, remplacez-les par vos vrais Ad Unit IDs !

## Emplacement des Annonces

### Interstitial Ads
- Affichées lors de l'ouverture d'une **leçon** (`LessonDetailView`)
- Affichées lors de l'ouverture d'un **exercice/quiz** (`ExerciseView`)

### Rewarded Ads
- Affichées **avant** l'affichage des résultats d'un quiz (multi-question)
- Affichées **avant** l'affichage des résultats d'un exercice de code completion
- Affichées **avant** le feedback d'un quiz legacy (single question)

### App Open Ads
- Affichées lors de **l'ouverture de l'application** (après un délai de 0.5 seconde)

## Note sur les Tests

En mode DEBUG, les annonces de test sont utilisées automatiquement par AdMob si vous utilisez les Ad Unit IDs de test fournis dans le code.

Pour tester avec de vraies annonces de test même avec vos Ad Unit IDs réels, vous pouvez utiliser les Device IDs de test AdMob dans votre console AdMob.

## Support

Pour plus d'informations, consultez la [documentation officielle AdMob](https://developers.google.com/admob/ios).

