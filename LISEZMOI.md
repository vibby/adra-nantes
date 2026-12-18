# ADRA Nantes – site statique

Les sources sont dans `src/` et le site prêt à publier dans `dist/`.

## Mettre en ligne (FTP)
1. Faites une sauvegarde complète de l'ancien WordPress (fichiers + base de données).
2. Videz le dossier du site sur le serveur (souvent `www/` ou `public_html/`).
3. Envoyez **tout le contenu** de `dist/`, y compris le fichier caché `.htaccess`.

## Pages
- `src/index.html` : accueil
- `src/maraudes/index.html` : page « Maraudes à Nantes »
- `src/devenir-benevole/index.html` : page « Devenir bénévole »
- `src/404.html` : page d'erreur

Les blocs communs à toutes les pages sont dans `src/_inc/` : `style.css` (styles), `header.html` (logo et menu), `contact.html` (bloc contact), `footer.html`, `script.html`, `sprite.svg` (icônes). Les pages les incluent avec `{{INC nom-du-fichier}}`.

## Modifier un texte
Modifiez le fichier de la page dans `src/` (ou le bloc commun dans `src/_inc/`), puis poussez sur `main` : GitHub construit et met en ligne le site. En local, `./build.sh` (Node.js requis) génère `dist/`.

## Ajouter une page
Copiez `src/maraudes/` vers `src/nouvelle-page/`, adaptez le titre, la description, l'URL canonique et le contenu, ajoutez l'adresse dans `src/sitemap.xml` et un lien dans `src/_inc/header.html`.

## Ce que fait `.htaccess`
- Force le HTTPS et le domaine sans `www`.
- Redirige les anciennes adresses WordPress (`/blog/`, `/2024/…`, `?p=…`) vers l'accueil et renvoie « 410 Gone » pour `/wp-admin`, `/wp-content`, etc.
- Compresse les fichiers et règle le cache des navigateurs (images et police : 1 an).
- Si vous remplacez une image en gardant le même nom, renommez-la (ex. `hero-800-v2.avif`) pour éviter que les visiteurs voient l'ancienne en cache.

## Déploiement automatique (GitHub Actions)
Chaque `git push` sur `main` construit le site et l'envoie sur le FTP (`.github/workflows/deploy.yml`).

À configurer une fois dans GitHub → *Settings* → *Environments* → *prod* (le workflow utilise cet environnement ; des secrets de dépôt fonctionnent aussi) :
- **Secrets** : `FTP_SERVER` (ex. `ftp.monhebergeur.fr`), `FTP_USERNAME`, `FTP_PASSWORD`.
- **Variables** (facultatives) : `FTP_SERVER_DIR` = dossier du site sur le serveur, terminé par `/` (ex. `www/` chez OVH, `public_html/` chez o2switch ; `./` par défaut) ; `FTP_PROTOCOL` = `ftps` (par défaut) ou `ftp` si l'hébergeur ne gère pas le FTPS.

Le déploiement n'envoie que les fichiers modifiés et ne supprime pas les fichiers de l'ancien WordPress : supprimez-les à la main après les avoir sauvegardés.
On peut aussi relancer un déploiement depuis l'onglet *Actions* → *Déploiement FTP* → *Run workflow*.

## Images
Le site affiche actuellement des emplacements (`<div class="ph" …>`) à la place des photos : la description indiquée dans chaque emplacement dit quelle photo y mettre.
Pour remettre une photo, déposez-la dans `src/assets/img/` (de préférence en `.webp` ou `.avif`, 800 px de large au plus) et remplacez l'emplacement par
`<img src="/assets/img/ma-photo.webp" width="800" height="600" alt="Description de la photo" loading="lazy" decoding="async">`.
