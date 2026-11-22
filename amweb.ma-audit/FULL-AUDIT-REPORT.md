# Audit SEO complet – www.amweb.ma

Date : 22/11/2026 · Type d'activité : agence web locale (ProfessionalService) à Kénitra, clients Kénitra / Rabat / Salé / Maroc · Pages analysées : 66 (site construit localement) + vérifications en ligne.

## Score : 86 / 100

| Catégorie | Poids | Score |
|---|---|---|
| SEO technique | 22 % | 88 |
| Qualité du contenu | 23 % | 82 |
| SEO on-page | 20 % | 90 |
| Données structurées | 10 % | 92 |
| Performance (CWV) | 10 % | 92 |
| Préparation recherche IA | 10 % | 85 |
| Images | 5 % | 95 |

## SEO technique
Ce qui fonctionne :
- HTTPS partout, HSTS actif, `http` → `https` en 308.
- `/offres.html` → `/offres` et `/index.html` → `/` en 308 (URL propres, pas de doublons).
- Vraie erreur 404 sur les pages inexistantes.
- `robots.txt` correct (admin et API bloqués, sitemap déclaré, robots IA autorisés).
- `sitemap.xml` : 65 URL, **toutes en 200**, avec hreflang FR/EN/AR et x-default.
- Admin en `noindex` par en-tête HTTP et bloqué dans robots.txt.
- Une balise canonique par page.

Problèmes :
- **Important** – `https://amweb.ma` redirige vers `www` en **307 (temporaire)** au lieu de 308. Réglage dans le tableau de bord Vercel.
- **Important** – Les pages publiques n'avaient en ligne que HSTS comme en-tête de sécurité. Corrigé dans `vercel.json` (pas encore déployé).

## SEO on-page
- 66/66 pages ont un titre, une meta description, un seul H1, une hiérarchie de titres sans saut, Open Graph complet.
- Aucun titre ni description en double.
- Aucun lien interne cassé.
- 28 titres entre 61 et 70 caractères : le code (`fit_title`, `build/site.py`) limite volontairement à 70. Faible priorité.
- `mentions-legales` en noindex : voulu.

## Contenu
- Pages métiers (28) et villes (3) riches et ciblées, FAQ sur les pages clés, prix affichés : très bon pour l'intention locale.
- 14 articles de conseils en FR, dont 6 traduits en EN/AR. **8 articles FR sans version EN/AR.**
- E-E-A-T : articles signés par l'organisation, pas par une personne. Ajouter un auteur réel avec biographie.

## Données structurées
- JSON-LD valide sur toutes les pages.
- Accueil : ProfessionalService complet (adresse, géo, horaires, téléphone, catalogue d'offres, sameAs Instagram/TikTok), WebSite, WebPage, BreadcrumbList.
- Pages villes/métiers : Service + FAQPage + BreadcrumbList. Articles : Article + FAQPage + BreadcrumbList.
- Piste : ajouter un `Person` auteur sur les articles.

## Performance (mesure locale, mobile simulé, CPU ×4, réseau lent)
Le test Google PageSpeed n'était pas disponible (limite quotidienne atteinte).

| Page | LCP | CLS | Poids |
|---|---|---|---|
| Accueil | 1,6 s | 0 | 288 Ko |
| Création site web Kénitra | 1,6 s | 0 | 253 Ko |
| Prix site vitrine Rabat | 1,2 s | 0 | 288 Ko |

Tout est sous les seuils « bon » de Google (LCP < 2,5 s, CLS < 0,1). Polices préchargées, pas de ressource > 50 Ko.

## Images
- Toutes les images ont un attribut `alt` et des dimensions (pas de décalage de mise en page).
- Formats modernes utilisés pour les images de contenu.

## Préparation recherche IA (GEO)
- `llms.txt` présent et bien structuré (pages, villes, métiers).
- Robots IA (GPTBot, ClaudeBot, PerplexityBot…) non bloqués.
- FAQ et prix explicites : bons passages citables.
- Pistes : auteur identifié, plus de mentions de la marque sur d'autres sites, fiche Google Business à jour (utilisée par Gemini / AI Overviews pour le local).

## Hors du site (non vérifiable depuis le code)
- Fiche Google Business Profile, avis, cohérence nom/adresse/téléphone dans les annuaires, liens entrants.

Voir `ACTION-PLAN.md` pour la liste priorisée.
