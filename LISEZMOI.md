# ADRA Nantes – site statique

Les sources sont dans `src/` et le site prêt à publier dans `dist/`.

## Mettre en ligne (FTP)
1. Faites une sauvegarde complète de l'ancien WordPress (fichiers + base de données).
2. Videz le dossier du site sur le serveur (souvent `www/` ou `public_html/`).
3. Envoyez **tout le contenu** de `dist/`, y compris le fichier caché `.htaccess`.

## Modifier un texte
Modifiez `src/index.html`, puis lancez `./build.sh` (Node.js requis) pour régénérer `dist/`.
Pour une retouche rapide, vous pouvez aussi éditer `dist/index.html` directement : le fichier est minifié mais reste lisible.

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
