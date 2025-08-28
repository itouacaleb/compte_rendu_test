# MondialGP – Test Flutter

## Lancer le projet

1. Flutter 3.22+ installé
2. `flutter pub get`
3. Ajouter des images mock dans `assets/images/` : `demandeur.jpg`, `porteur.jpg`
4. `flutter run`

## Stack

- Flutter + GetX (state & navigation)
- Données mock
- qr_flutter (QR), image_picker (photo), share_plus (partage)

## Flux couverts

- Welcome (profil)
- Accueil (liste annonces)
- Détail (infos, actions)
- Changement de statut (animation)
- Génération QR + PIN (partage)
- Remise du colis (photo + confirmation QR/PIN)
- Confirmation de livraison
