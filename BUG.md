#  Bugs

## Bug d'animation de progress bar
Original
```swift
var body: some View {
  formView
    .scrollBounceBehavior(.basedOnSize)
    .navigationBarBackButtonHidden()
    .safeAreaBar(edge: .top) {
      headerView
    }
    .safeAreaBar(edge: .bottom) {
      footerView
    }
}
```

### Pourquoi l'animation est perdue avec `.safeAreaInset`

Le problème vient de l'**identité structurelle** de `formView` en SwiftUI.

`formView` contient un `switch vm.step` qui retourne trois types de vues différents (`SignUpMainInfos`, `SignUpAdditionalInfos`, `SignUpFoodInfos`). Quand `vm.step` change, SwiftUI remplace toute la branche active par une nouvelle vue ayant une identité distincte.

Comme `.safeAreaInset(edge: .top)` (ainsi que `.safeAreaBar(edge: .bottom)`) est attaché **directement à `formView`**, le cycle de vie de `headerView` est lié à celui de la branche courante du `switch` :

1. À chaque changement d'étape, `headerView` et `StepProgressBar` sont **détruits puis recréés** de zéro.
2. `StepProgressBar` est réinitialisé directement avec la nouvelle valeur de `current` (ex. `2`) sans avoir connu l'ancienne (`1`).
3. `.animation(.smooth, value: current)` ne détecte aucune variation de valeur sur une même instance de vue et n'anime donc rien.

---

### Solution : conserver `.safeAreaInset` avec une identité stable

Pour garder le comportement de `.safeAreaInset` (notamment le défilement du contenu sous la barre vitrée en haut) tout en préservant l'animation, il faut encapsuler `formView` dans un conteneur concret comme un `ZStack` avant d'appliquer les modificateurs :

```swift
var body: some View {
  ZStack {
    formView
  }
  .scrollBounceBehavior(.basedOnSize)
  .navigationBarBackButtonHidden()
  .safeAreaInset(edge: .top) {
    headerView
  }
  .safeAreaBar(edge: .bottom) {
    footerView
  }
}
```

Le `ZStack` conserve toujours le même type et la même identité entre les étapes : seul son enfant interne change, tandis que `headerView` et `footerView` restent en place et s'animent normalement.

> **Attention :** Évite d'utiliser `Group { formView }` à la place du `ZStack`. `Group` étant transparent en SwiftUI, il redistribue les modificateurs à chaque branche du `switch` et reproduit exactement le même problème.


## Le formulaire reste figé après avoir lancé une requete si le serveur ne fonctionne pas
Solution
```swift
let configuration = URLSessionConfiguration.default
configuration.timeoutIntervalForRequest = 20   // Échoue après 20s sans réponse
configuration.timeoutIntervalForResource = 30  // Échoue après 30s au total
configuration.waitsForConnectivity = false     // Échoue immédiatement si le réseau est coupé
self.session = URLSession(configuration: configuration)
```
