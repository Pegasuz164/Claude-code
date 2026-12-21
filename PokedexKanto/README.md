# Pokédex national — app iOS (SwiftUI)

Un Pokédex interactif, en français, des **1025 Pokémon des 9 générations** : Kanto, Johto, Hoenn, Sinnoh, Unys, Kalos, Alola, Galar, Hisui et Paldea.

## Fonctionnalités

- **Pokédex** : choix de la région (Toutes, ou une région parmi les 10), grille de cartes colorées selon le type, recherche par nom (français ou anglais) ou par numéro, filtres par type, tri (numéro, nom, puissance, poids, taille), bouton « Pokémon au hasard ».
- **Fiche détaillée** :
  - illustration officielle, avec bascule vers la **version chromatique** (shiny) ;
  - balayage gauche/droite ou flèches pour passer au Pokémon précédent/suivant ;
  - **Infos** : description du Pokédex, **lue à voix haute** (synthèse vocale française), taille, poids, talents (dont talent caché), taux de capture ;
  - **Stats** : barres animées et total ;
  - **Évolutions** : chaîne complète (y compris les branches d'Évoli), y compris les liens entre générations (Pichu → Pikachu, Nosferalto → Nostenfer, Évoli → Mentali/Noctali, Azurill → Marill, Okéoké → Qulbutoké…), touche un Pokémon pour y aller ;
  - **Faiblesses** : faiblesses, résistances et immunités calculées à partir de la table des types.
- **Quiz « Qui est-ce ? »** : devine le Pokémon d'après sa silhouette, avec score, série et record, sur toutes les régions ou une seule.
- **Ma collection** : marque des Pokémon comme capturés ou favoris (aussi en maintenant le doigt sur une carte), avec la progression globale et par région.
- Retours haptiques, mode sombre, iPhone et iPad.

Les données (noms, descriptions, stats, types, talents, évolutions) sont **intégrées à l'app**
(`PokedexKanto/Resources/pokemon.json`). Les illustrations sont téléchargées depuis le dépôt
PokeAPI sprites puis **mises en cache sur l'appareil** : elles restent disponibles hors ligne une fois vues.

## Lancer l'app

Prérequis : un Mac avec **Xcode 16** ou plus récent. L'app cible **iOS 17+**.

1. Ouvre `PokedexKanto/PokedexKanto.xcodeproj` dans Xcode.
2. Choisis un simulateur (par exemple iPhone 16) puis ⌘R.
3. Pour l'installer sur ton iPhone : sélectionne la cible *PokedexKanto* → *Signing & Capabilities* →
   choisis ton équipe (un compte Apple gratuit suffit), change si besoin le *Bundle Identifier*
   (`com.example.PokedexKanto`) en quelque chose d'unique, branche ton iPhone et lance.

## Structure

```
PokedexKanto/
├── PokedexKanto.xcodeproj
├── build_data.py              # régénère pokemon.json depuis les CSV de PokeAPI
└── PokedexKanto/
    ├── PokedexKantoApp.swift
    ├── Models/                # Pokemon, PokemonType, TypeChart
    ├── Services/              # PokedexStore, ImageLoader (cache), Narrator (voix)
    ├── Views/                 # Pokédex, Quiz, Collection, composants
    │   └── Detail/            # fiche détaillée et ses onglets
    ├── Resources/pokemon.json
    └── Assets.xcassets
```

## Étendre aux autres générations

`build_data.py` construit le JSON à partir des fichiers CSV du dépôt
[PokeAPI/pokeapi](https://github.com/PokeAPI/pokeapi/tree/master/data/v2/csv) :

```bash
python3 build_data.py <dossier_des_csv> PokedexKanto/Resources/pokemon.json 1025
```

Le 3e argument est le dernier numéro inclus. Si une nouvelle génération sort, mets à jour les CSV, relance le script avec le nouveau dernier numéro et ajoute la région dans `Models/Region.swift`.

## Crédits

Données et illustrations : [PokeAPI](https://pokeapi.co). Pokémon et les noms associés sont des marques
de Nintendo, Game Freak et The Pokémon Company. Projet personnel, non affilié et sans but commercial.
