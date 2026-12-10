# Cuisine de Noël

Petite appli web pour organiser les repas d'une semaine de vacances :

- **Équipes** : tirage au sort d'équipes de 2, modifiables par glisser-déposer.
- **Semaine** : chaque repas (midi et soir) avec son équipe, et entrée / plat / dessert, chacun activable.
- **Courses** : liste des ingrédients de tous les repas à venir, avec un toggle « pris ».
- **Historique** : les jours passés y sont rangés automatiquement.
- Mode nuit, français / anglais, dates de début et de fin réglables.

Tout tient dans un seul fichier : `index.html`.

## Données partagées

L'appli choisit toute seule où enregistrer :

| Où la page est ouverte | Stockage |
| --- | --- |
| Lien claude.ai (artifact) | base partagée de claude.ai |
| GitHub Pages ou ailleurs, avec Supabase configuré | table Supabase `kv`, en temps réel |
| Sinon | navigateur de l'appareil uniquement (pas de partage) |

### Configurer Supabase

1. Créer un projet gratuit sur [supabase.com](https://supabase.com).
2. Dans **SQL Editor**, coller le contenu de [`supabase.sql`](supabase.sql) et cliquer sur **Run**.
3. Dans **Project Settings > API**, copier l'**URL du projet** et la clé **anon / publishable**.
4. Les coller en haut du script de `index.html` :

   ```js
   const SUPABASE_URL = 'https://xxxx.supabase.co';
   const SUPABASE_KEY = 'eyJ…';
   ```

La clé *anon* est prévue pour être publique. Attention : avec les règles de `supabase.sql`,
toute personne qui a le lien de la page peut lire et modifier les données.

## Mise en ligne

La page est publiée avec GitHub Pages depuis la branche `main`.
