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

## Structure du Projet

*   `R/` : Scripts R pour le chargement, nettoyage et visualisation des données.
*   `data/` : Dossier pour les données brutes (raw) et traitées (processed). **Note:** Les données brutes ne sont pas incluses dans le dépôt git (voir `.gitignore`).
*   `reports/` : Fichiers Quarto (`.qmd`) et styles CSS.
*   `outputs/` : Figures et fichiers générés.

## Auteur

Oussama Rachdi
