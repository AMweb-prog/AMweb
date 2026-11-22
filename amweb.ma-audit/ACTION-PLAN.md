# Plan d'action SEO – www.amweb.ma (22/11/2026)

Score de santé SEO estimé : **86 / 100**. Rien ne bloque l'indexation.

## Critique
Aucun.

## Important (cette semaine)
1. **Mettre en ligne les en-têtes de sécurité** – déjà ajoutés dans `vercel.json` (nosniff, Referrer-Policy, X-Frame-Options, Permissions-Policy) mais pas encore déployés. Action : commit + push.
2. **Redirection `amweb.ma` → `www.amweb.ma` en 307 (temporaire)** – doit être 308 (permanente) pour transmettre toute l'autorité. Action (tableau de bord Vercel) : Settings → Domains → amweb.ma → Edit → « 308 Permanent Redirect ».
3. ~~**Auteur visible sur les articles**~~ – FAIT : signature « Rédigé par l'équipe AMweb, studio web et digital à Kénitra » (lien vers la section À propos) sur les 26 articles FR/EN/AR, plus « Mis à jour le … » quand un article est modifié après sa publication. Les données structurées relient déjà l'auteur à la fiche entreprise.

## Moyen (ce mois-ci)
4. **8 articles uniquement en français** (menu QR code, paiement en ligne, prix application mobile, prix SEO, prix e-commerce, prix site vitrine Rabat, site restaurant Kénitra, site web ou Instagram) – les traduire en EN/AR et ajouter les hreflang.
5. **Google Business Profile** – vérifier que la fiche existe, avec le même nom, adresse et téléphone (+212 780 611 376) que le site, des photos et des catégories correctes.
6. **Avis clients** – demander des avis Google aux clients satisfaits de façon régulière.

## Faible (plus tard)
7. Titres de 61 à 70 caractères (28 pages) : choix volontaire du code (limite 70 de Bing), Google peut couper la fin. Acceptable.
8. Balise `meta keywords` : ignorée par Google, sans effet négatif.
9. Vérifier que le compte X `@amweb_ma` (balise `twitter:site`) existe ; sinon retirer la balise ou l'ajouter à `sameAs`.
10. Liens entrants : obtenir des liens depuis des annuaires marocains, partenaires et clients (« site réalisé par AMweb »).
