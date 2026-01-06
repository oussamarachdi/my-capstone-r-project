# Analyse des Entreprises en Tunisie

Ce projet analyse la répartition géographique et sectorielle des entreprises tunisiennes (personnes morales) en utilisant des données ouvertes. Il génère un rapport HTML interactif et une présentation slides.

## Prérequis

Pour exécuter ce projet, vous avez besoin de :

*   [R](https://cloud.r-project.org/)
*   [RStudio](https://posit.co/download/rstudio-desktop/)
*   [Quarto](https://quarto.org/docs/get-started/) (généralement inclus avec RStudio récent)

## Installation

1.  Clonez ce dépôt ou téléchargez les fichiers.
2.  Ouvrez le fichier `my-capstone-project.Rproj` dans RStudio.
3.  Installez les packages R nécessaires en exécutant le script `R/01_packages.R` ou en lançant la commande suivante dans la console R :

```r
install.packages(c(
  "tidyverse", "lubridate", "ggplot2", "patchwork",
  "here", "gt", "readxl", "janitor", "scales",
  "plotly", "sf", "rnaturalearth", "rnaturalearthdata"
))
```

## Utilisation

### Générer le Rapport

Ouvrez `reports/capstone-report.qmd` et cliquez sur le bouton **Render** dans RStudio, ou exécutez dans le terminal :

```bash
quarto render reports/capstone-report.qmd
```

### Générer les Slides

Ouvrez `reports/slides.qmd` et cliquez sur **Render**, ou exécutez :

```bash
quarto render reports/slides.qmd
```

## Lancer un Serveur Local (Quarto Preview)

Pour travailler sur le rapport avec un rechargement en direct (live reload) à chaque modification, vous pouvez lancer un serveur local Quarto.

**Via le Terminal :**

```bash
# Pour le rapport
quarto preview reports/capstone-report.qmd

# Pour les slides
quarto preview reports/slides.qmd
```

**Via RStudio :**
Cochez la case "Render on Save" en haut de l'éditeur lorsque vous modifiez un fichier `.qmd`.

## Déploiement

Le projet est configuré pour générer les fichiers HTML dans le dossier `docs/` (configuré dans `_quarto.yml`). Cela facilite le déploiement sur plusieurs plateformes.

### Option 1 : Netlify Drop (Le plus simple)

1.  Générez votre rapport (`quarto render`).
2.  Allez sur [Netlify Drop](https://app.netlify.com/drop).
3.  Glissez-déposez le dossier `docs/` dans la zone indiquée.
4.  Votre site est en ligne !

### Option 2 : GitHub Pages

1.  Poussez ce projet sur GitHub.
2.  Allez dans les **Settings** de votre dépôt -> **Pages**.
3.  Dans "Build and deployment", choisissez **Source** = `Deploy from a branch`.
4.  Choisissez la branche `main` et le dossier `/docs`.
5.  Sauvegardez. Votre site sera accessible à l'adresse `https://votre-user.github.io/votre-repo/`.

### Option 3 : Quarto Publish

Vous pouvez aussi utiliser la commande intégrée pour publier sur Netlify, Vercel ou Quarto Pub :

```bash
quarto publish netlify
# ou
quarto publish vercel
```

## Structure du Projet

*   `R/` : Scripts R pour le chargement, nettoyage et visualisation des données.
*   `data/` : Dossier pour les données brutes (raw) et traitées (processed). **Note:** Les données brutes ne sont pas incluses dans le dépôt git (voir `.gitignore`).
*   `reports/` : Fichiers Quarto (`.qmd`) et styles CSS.
*   `outputs/` : Figures et fichiers générés.
*   `docs/` : Dossier de sortie contenant les fichiers HTML générés pour le déploiement.

## Auteur

Oussama Rachdi
