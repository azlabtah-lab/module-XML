# Activité pratique n° 5 — Data Analytics avec Tableau Public

Tableau de bord interactif de gestion des ressources humaines (RH), construit dans
**Tableau Public** à partir du fichier `HR_dataset.xlsx` (feuille `Employees`,
22 211 employés).

- **Classeur publié sur Tableau Public :** https://public.tableau.com/app/profile/aziz.labtah/viz/DashboardRH-Devoir5ENSET/Effectiftotal
- **Données :** [`data/HR_dataset.xlsx`](data/HR_dataset.xlsx)
## État d'avancement

| Élément | État |
|---|---|
| KPI 1 – Effectif total (22 211) | ✅ feuille « Effectif total » |
| KPI 2 – Employés actifs (19 987) | ✅ feuille « Employes actifs » |
| KPI 3 – Nombre de départements (13) | ✅ feuille « Departements » |
| Bar chart – Effectif par département (trié, étiquettes) | ✅ feuille « Effectif par departement » |
| Map chart – Distribution par État (dégradé) | ✅ feuille « Distribution par Etat » |
| Tree map – Répartition par ville | ⏳ à faire |
| Line chart – Évolution des recrutements + tendance | ⏳ à faire |
| Histogramme – Tranches d'âge | ⏳ à faire |
| Dashboard assemblé + filtrage croisé | ⏳ à faire |
| Export PDF | ⏳ à faire |

---

## Étape 1 — Importation et connexion aux données

1. Tableau Public → *Connect* → **Microsoft Excel** → `HR_dataset.xlsx` → feuille `Employees`.
2. Dans l'onglet *Data Source*, vérifier les types :
   - `Hire Date` et `Termdate` → **Date** ;
   - `Age` → **Nombre (entier)** ;
   - `Location State` → rôle géographique **State/Province** (icône globe) ;
   - `Location City` → rôle géographique **City** (icône globe).
3. **Dimensions** (bleu, qualitatif) : `Id`, `Complete Name`, `Department`,
   `Employement Status`, `Gender`, `Jobtitle`, `Location`, `Location City`, `Location State`.
   **Mesures** (vert, quantitatif) : `Age`, `Terminated`, et la mesure automatique
   `Employees (Count)` (nombre de lignes, nommée d'après la feuille `Employees`).
   Dans la suite, « Employee Count » désigne cette mesure.

> Les noms réels des colonnes du fichier diffèrent un peu de l'énoncé :
> `Employement Status` (avec un « e »), `Location City`, `Location State`.
> Il y a aussi `Location` (HQ / Remote), `Jobtitle`, `Terminated` (0/1) et `Termdate`.

## Étape 2 — Indicateurs clés (KPI)

| Feuille | Construction | Valeur attendue |
|---|---|---|
| **KPI 1 – Effectif total** | `Id` sur *Texte* → *Mesure → Compte* (ou `Employee Count`) ; *Fit Width*, aligné à gauche | **22 211** |
| **KPI 2 – Employés actifs** | Même feuille + `Employement Status` dans *Filtres* → cocher **Active** | **19 987** |
| **KPI 3 – Départements** | `Department` sur *Texte* → *Mesure → Compte (distinct)* | **13** |

## Étape 3 — Graphiques

**Effectif par département (Bar Chart)** — `Department` en lignes, `Employee Count`
en colonnes, tri décroissant, étiquettes affichées.

| Département | Effectif | | Département | Effectif |
|---|---:|---|---|---:|
| Engineering | 6 686 | | Business Development | 1 641 |
| Accounting | 3 333 | | Research and Development | 1 084 |
| Sales | 1 832 | | Support | 954 |
| Human Resources | 1 807 | | Product Management | 641 |
| Training | 1 691 | | Marketing | 494 |
| Services | 1 685 | | Legal | 311 |
| | | | Auditing | 52 |

**Distribution par État (Map Chart)** — double-clic sur `Location State`, puis
`Employee Count` sur *Couleur* (dégradé). Si un État n'est pas reconnu :
*Map → Edit Locations → Country/Region : United States*.

Ohio 18 024 · Pennsylvania 1 114 · Illinois 868 · Indiana 699 · Michigan 673 ·
Kentucky 451 · Wisconsin 382 (7 États).

**Répartition par ville (Tree Map)** — `Location City` sur *Détail* + *Libellé*,
`Employee Count` sur *Taille* et *Couleur*. 77 villes ; les plus grandes :
Cleveland 16 871, Chicago 351, Philadelphia 325, Pittsburgh 293, Cincinnati 285.

**Évolution des recrutements (Line Chart)** — `YEAR(Hire Date)` en colonnes,
`Employee Count` en lignes ; panneau *Analytics* → glisser **Trend Line**.
Recrutements stables entre 1 000 et 1 150 par an de 2001 à 2020
(220 seulement en 2000, première année du fichier).

**Distribution par âge (Histogramme)** — clic droit sur `Age` → *Create → Bins*
(taille 10), puis *Show Me → Histogram*. Âges de 20 à 57 ans :

| Tranche | 20-29 | 30-39 | 40-49 | 50-57 |
|---|---:|---:|---:|---:|
| Effectif | 5 846 | 6 154 | 5 881 | 4 330 |

## Étape 4 — Dashboard

1. *New Dashboard* → *Size : Automatic*.
2. Bloc horizontal en haut avec les 3 KPI.
3. Grille : Bar Chart, Map, Tree Map, Line Chart, Histogramme.
4. Filtrage croisé : sélectionner le Bar Chart (ou la carte) → icône entonnoir
   **Use as Filter**.
5. Test : clic sur *Engineering* → KPI 1 = 6 686 et tous les graphiques se mettent à jour ;
   clic sur *Ohio* sur la carte → KPI 1 = 18 024.

## Étape 5 — Publication et export

- *File → Save to Tableau Public* → copier l'URL du dashboard en haut de ce README.
- *File → Export as PDF* (ou *Export as PowerPoint*) → `dashboard-rh.pdf`.
