# -*- coding: utf-8 -*-
"""French-only pages: city landing pages and legal pages."""
import json, re, html, zlib

BASE = 'https://www.amweb.ma/'
DATE = '2026-10-11'
DATE_FR = '28 novembre 2026'

WIKI = {
    'site': ('https://fr.wikipedia.org/wiki/Site_web', 'Site web (Wikipédia)'),
    'rwd': ('https://fr.wikipedia.org/wiki/Site_web_r%C3%A9actif', 'Site web réactif (Wikipédia)'),
    'seo': ('https://fr.wikipedia.org/wiki/Optimisation_pour_les_moteurs_de_recherche', 'Optimisation pour les moteurs de recherche (Wikipédia)'),
    'ecom': ('https://fr.wikipedia.org/wiki/Commerce_en_ligne', 'Commerce en ligne (Wikipédia)'),
    'crm': ('https://fr.wikipedia.org/wiki/Gestion_de_la_relation_client', 'Gestion de la relation client (Wikipédia)'),
    'kenitra': ('https://fr.wikipedia.org/wiki/K%C3%A9nitra', 'Kénitra (Wikipédia)'),
    'rabat': ('https://fr.wikipedia.org/wiki/Rabat', 'Rabat (Wikipédia)'),
    'sale': ('https://fr.wikipedia.org/wiki/Sal%C3%A9', 'Salé (Wikipédia)'),
    'temara': ('https://fr.wikipedia.org/wiki/T%C3%A9mara', 'Témara (Wikipédia)'),
    'maroc': ('https://fr.wikipedia.org/wiki/Maroc', 'Maroc (Wikipédia)'),
}
EXT = {
    'datareportal': ('https://datareportal.com/reports/digital-2026-morocco', 'DataReportal, Digital 2026: Morocco'),
    'gsc': ('https://developers.google.com/search/docs/fundamentals/seo-starter-guide?hl=fr', 'Google Search Central, guide de démarrage SEO'),
    'gbp': ('https://www.google.com/intl/fr/business/', 'Google Business Profile'),
    'psi': ('https://pagespeed.web.dev/', 'Google PageSpeed Insights'),
    'cndp': ('https://www.cndp.ma/', 'CNDP, Commission nationale de contrôle de la protection des données à caractère personnel'),
    'cmi': ('https://www.cmi.co.ma/', 'CMI, Centre Monétique Interbancaire'),
}

SHELL = """<!DOCTYPE html>
<html lang="{{LANG}}" dir="{{DIR}}" data-theme="dark">
<head>
  {{GTM_HEAD}}
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover" />
  {{BOOT}}
  {{HEADMETA}}
  <meta name="author" content="AMweb" />
  <meta name="robots" content="__ROBOTS__" />
  <meta name="geo.region" content="MA" />
  <meta name="geo.placename" content="Kénitra, Maroc" />
  <meta property="og:type" content="__OGTYPE__" />
  <meta property="og:image" content="https://www.amweb.ma/assets/img/og-image.jpg" />
  <meta property="og:image:width" content="1200" />
  <meta property="og:image:height" content="630" />
  <meta property="og:site_name" content="AMweb" />
  <meta name="twitter:card" content="summary_large_image" />
  <meta name="twitter:image" content="https://www.amweb.ma/assets/img/og-image.jpg" />
  {{ASSETS_HEAD}}
  <script type="application/ld+json">
__SCHEMA__
  </script>
  {{GA}}
</head>
<body data-page="__PAGE__">
  {{GTM_BODY}}
  {{SPRITE}}
  {{NAV}}
  <main id="main">
__MAIN__
  </main>
  {{FOOTER}}
  {{SCRIPTS}}
</body>
</html>
"""


def shell(main, schema, page, ogtype='website', robots='index, follow, max-snippet:-1, max-image-preview:large'):
    return (SHELL.replace('__MAIN__', main).replace('__SCHEMA__', json.dumps(schema, ensure_ascii=False, indent=2))
            .replace('__PAGE__', page).replace('__OGTYPE__', ogtype).replace('__ROBOTS__', robots))


def crumbs(items, R):
    out = []
    for i, (label, href) in enumerate(items):
        if href is None:
            out.append(f'<span aria-current="page">{label}</span>')
        else:
            out.append(f'<a href="{href}">{label}</a>')
    return '<nav class="crumbs" aria-label="Fil d\'Ariane">' + '<span aria-hidden="true">/</span>'.join(out) + '</nav>'


def crumbs_schema(items):
    return {"@type": "BreadcrumbList", "itemListElement": [
        {"@type": "ListItem", "position": i + 1, "name": n, "item": BASE + u} for i, (n, u) in enumerate(items)]}


def faq_schema(faq):
    return {"@type": "FAQPage", "mainEntity": [
        {"@type": "Question", "name": q, "acceptedAnswer": {"@type": "Answer", "text": re.sub('<[^>]+>', '', a)}} for q, a in faq]}


def faq_html(faq, title='Questions fréquentes.'):
    items = ''.join(f'''
          <details{' open' if i == 0 else ''}>
            <summary><span>{q}</span> <i class="ph ph-plus" aria-hidden="true"></i></summary>
            <p class="ans">{a}</p>
          </details>''' for i, (q, a) in enumerate(faq))
    return f'''
    <section class="section" aria-labelledby="faq-title" style="padding-top:0">
      <div class="wrap faq-grid">
        <h2 class="h2 display" id="faq-title">{title}</h2>
        <div class="faq">{items}
        </div>
      </div>
    </section>'''


def ask_block(topic=''):
    return f'''
    <section class="section" id="question" aria-labelledby="ask-title" style="padding-top:0">
      <div class="wrap">
        <div class="ask">
          <div class="ask-copy">
            <h2 class="ask-title display" id="ask-title">Une question sur ce sujet ?</h2>
            <p class="lead">Posez-la ici. On vous répond personnellement sur WhatsApp sous 2 h en semaine, sans engagement.</p>
            <p class="status" data-status></p>
          </div>
          <form class="form ask-form" data-topic="{html.escape(topic, quote=True)}" novalidate aria-label="Poser une question">
            <div class="form-row">
              <div class="field"><label for="qname-{zlib.crc32(topic.encode()) % 999}">Nom</label><input id="qname-{zlib.crc32(topic.encode()) % 999}" name="qname" type="text" autocomplete="name" required /><span class="err">Indiquez votre nom.</span></div>
              <div class="field"><label for="qcontact-{zlib.crc32(topic.encode()) % 999}">WhatsApp ou email</label><input id="qcontact-{zlib.crc32(topic.encode()) % 999}" name="qcontact" type="text" autocomplete="tel" required placeholder="+212 6XX XXX XXX" /><span class="err">Indiquez un numéro ou un email.</span></div>
            </div>
            <div class="field"><label for="qtext-{zlib.crc32(topic.encode()) % 999}">Votre question</label><textarea id="qtext-{zlib.crc32(topic.encode()) % 999}" name="qtext" rows="4" required placeholder="Par exemple : combien de temps pour mettre ma boutique en ligne ?"></textarea><span class="err">Écrivez votre question.</span></div>
            <button type="submit" class="btn btn-primary btn-full"><i class="ph ph-whatsapp-logo" aria-hidden="true"></i> Envoyer ma question</button>
            <p class="form-note">Votre question s'ouvre dans WhatsApp, prête à envoyer.</p>
          </form>
        </div>
      </div>
    </section>'''


def sources(keys):
    items = []
    for k in keys:
        url, label = WIKI.get(k) or EXT.get(k)
        items.append(f'<li><a href="{url}" target="_blank" rel="noopener">{label}</a></li>')
    return '<aside class="sources" aria-label="Sources"><h2>Sources et références</h2><ul>' + ''.join(items) + '</ul></aside>'


def W(k, text=None):
    url, label = WIKI[k]
    return f'<a href="{url}" target="_blank" rel="noopener">{text or label}</a>'


def X(k, text=None):
    url, label = EXT[k]
    return f'<a href="{url}" target="_blank" rel="noopener">{text or label}</a>'


ORG = {"@id": BASE + "#localbusiness"}

# =====================================================================
# CITY PAGES
# =====================================================================
CITIES = [
    dict(slug='kenitra', name='Kénitra', wiki='kenitra',
         lead="AMweb est un studio web basé à Kénitra. On crée des sites vitrines, des boutiques en ligne et des applications pour les entreprises de la ville et de toute la région Rabat-Salé-Kénitra.",
         local=f"""<p>Kénitra change vite. Avec l'Atlantic Free Zone et l'usine Stellantis, la ville attire des entreprises, des sous-traitants et de nouveaux habitants. Pour un commerce, un cabinet ou une PME, ce sont autant de clients qui cherchent d'abord sur Google, depuis leur téléphone.</p>
<p>Travailler avec un studio basé à Kénitra, c'est pouvoir se rencontrer facilement et avancer avec une équipe qui connaît le marché local, ses quartiers et ses habitudes. On vous reçoit au studio sur rendez-vous, ou on échange en visio et par téléphone.</p>""",
         market="""<p>À Kénitra, on accompagne beaucoup de commerces de quartier, de Maamora à Bir Rami, du Val Fleuri à Ouled Oujih : cafés, restaurants, salons, boutiques. Leur premier besoin est simple : apparaître quand un habitant cherche « près de moi », avec des horaires justes et un numéro qui répond.</p>
<p>La ville compte aussi des sous-traitants industriels autour de l'Atlantic Free Zone, qui ont besoin d'un site sérieux, souvent en français et en anglais, pour rassurer des donneurs d'ordre. Et avec les étudiants de l'université Ibn Tofail et l'été à Mehdia, les activités saisonnières (location, restauration, loisirs) gagnent à préparer leur site avant la haute saison.</p>""",
         ideas=['restaurant', 'coffee-shop', 'barbier-coiffeur', 'location-voiture'],
         faq=[("Où se trouve AMweb ?", "Notre studio est à Kénitra. On vous reçoit sur rendez-vous, et on peut aussi travailler en visio ou par téléphone."),
              ("Combien coûte un site web à Kénitra ?", "Chez AMweb : landing page {{prix:landing}} MAD, Site Vitrine {{prix:vitrine}} MAD, Site sur mesure dès {{prix:ecommerce}} MAD, Pack Premium dès {{prix:premium}} MAD, avec facilités de paiement."),
              ("Pouvez-vous m'aider à apparaître sur Google Maps à Kénitra ?", "Oui. Notre offre SEO inclut l'optimisation de votre fiche Google Business Profile et du référencement local. Consultez aussi notre guide pour apparaître sur Google Maps à Kénitra.")]),
    dict(slug='rabat', name='Rabat', wiki='rabat',
         lead="Vous êtes à Rabat et vous cherchez un studio web réactif, avec des prix clairs ? AMweb, basé à Kénitra à moins d'une heure de la capitale, accompagne les entreprises de la capitale, de la première maquette au premier client.",
         local=f"""<p>Capitale administrative du Maroc, Rabat concentre ministères, institutions, professions libérales et PME de services. La concurrence en ligne y est forte : un site professionnel, rapide et bien référencé fait la différence entre être appelé ou être oublié.</p>
<p>On travaille avec vous en visio, par téléphone ou en rendez-vous selon votre projet, avec des étapes claires et des maquettes validées avant chaque développement.</p>""",
         market="""<p>À Rabat, une grande part de nos échanges se fait avec des professions libérales et des sociétés de services : cabinets, fiduciaires, médecins, centres de formation, consultants. À l'Agdal, à Hay Riad ou à Souissi, la clientèle compare sur Google et attend un site sobre, rapide et souvent bilingue français-arabe.</p>
<p>La capitale accueille aussi des écoles privées, des commerces haut de gamme et des restaurants qui visent une clientèle exigeante, y compris étrangère. Pour eux, la qualité des photos, la clarté des prix et la version anglaise comptent autant que le référencement.</p>""",
         ideas=['avocat', 'fiduciaire', 'cabinet-medical', 'ecole-privee'],
         faq=[("Travaillez-vous avec des entreprises à Rabat ?", "Oui. Basés à Kénitra, à moins d'une heure de Rabat, nous accompagnons des entreprises de toute la région Rabat-Salé-Kénitra, en visio, par téléphone ou en rendez-vous."),
              ("Combien coûte un site web à Rabat avec AMweb ?", "Les mêmes prix pour toute la région : landing page {{prix:landing}} MAD, Site Vitrine {{prix:vitrine}} MAD, Site sur mesure dès {{prix:ecommerce}} MAD, Pack Premium dès {{prix:premium}} MAD, avec facilités de paiement."),
              ("Pouvez-vous créer un site bilingue français et arabe ?", "Oui, nous créons des sites multilingues, y compris en arabe avec une mise en page adaptée à la lecture de droite à gauche.")]),
    dict(slug='sale', name='Salé', wiki='sale',
         lead="Commerçants, artisans, cabinets et PME de Salé : AMweb crée votre site web sur mesure, votre boutique en ligne ou votre application, avec des prix affichés et des facilités de paiement.",
         local=f"""<p>Ville jumelle de Rabat, sur l'autre rive du Bouregreg, Salé compte un tissu dense de commerces, d'artisans et de nouvelles zones d'activité. Beaucoup de clients comparent désormais les adresses sur Google avant de se déplacer : votre site et votre fiche Google sont votre première vitrine.</p>
<p>Basés à Kénitra, nous travaillons avec les entreprises de Salé en visio, par téléphone ou en rendez-vous, avec la même méthode et les mêmes prix pour toute la région.</p>""",
         market="""<p>À Salé, le tissu est fait de commerces de proximité, d'artisans et de petites entreprises, de Tabriquet à Hay Karima et Sala Al Jadida. Beaucoup vendent déjà sur WhatsApp et Instagram : un site leur permet de présenter leurs produits proprement, d'afficher leurs prix et de recevoir des commandes sans répondre à chaque message.</p>
<p>Les artisans, comme ceux de la poterie de l'Oulja, peuvent toucher une clientèle de tout le Maroc et de l'étranger avec une boutique en ligne. Et les entreprises installées à Technopolis ou dans les zones d'activité ont besoin d'un site professionnel pour leurs clients et leurs recrutements.</p>""",
         ideas=['boutique-vetements', 'boulangerie-patisserie', 'garage-auto', 'animalerie'],
         faq=[("Intervenez-vous à Salé ?", "Oui. Nous accompagnons les entreprises de Salé et de toute la région Rabat-Salé-Kénitra, en visio, par téléphone ou en rendez-vous."),
              ("Quel site choisir pour un commerce à Salé ?", "Pour lancer une offre rapidement, une landing page à {{prix:landing}} MAD suffit. Pour présenter votre activité et être trouvé sur Google, le Site Vitrine à {{prix:vitrine}} MAD est un excellent départ. Pour vendre en ligne, choisissez le Site sur mesure dès {{prix:ecommerce}} MAD."),
              ("Proposez-vous des facilités de paiement ?", "Oui, sur toutes nos formules, avec un échéancier défini ensemble avant le démarrage du projet.")]),
    dict(slug='temara', name='Témara', wiki='temara',
         lead="Commerces, cabinets, écoles et PME de Témara : AMweb crée votre site web, votre boutique en ligne ou votre landing page, avec des prix affichés dès {{prix:landing}} MAD et des facilités de paiement.",
         local=f"""<p>Aux portes de Rabat, Témara est l'une des villes qui grandissent le plus vite de la région. Nouveaux quartiers, familles qui s'installent, commerces qui ouvrent : la clientèle est là, et elle cherche d'abord sur Google, depuis son téléphone, « près de moi ».</p>
<p>Basés à Kénitra, nous travaillons avec les entreprises de Témara, d'Harhoura et de Skhirat en visio, par téléphone ou en rendez-vous, avec la même méthode et les mêmes prix que pour Rabat et Salé.</p>""",
         market="""<p>À Témara, beaucoup de nos demandes viennent de commerces de proximité et de services aux familles : instituts de beauté, salles de sport, écoles privées et crèches, pharmacies et parapharmacies, du Wifak à Massira et Guich Oudaya. Leur priorité : apparaître dans les recherches locales et recevoir des demandes sur WhatsApp.</p>
<p>La ville attire aussi des agences immobilières et des promoteurs, portés par les nouveaux programmes, et l'été autour d'Harhoura et de la côte fait vivre restaurants, cafés et locations. Pour eux, une landing page bien faite suffit souvent pour lancer une offre ou une saison, avant un site plus complet.</p>""",
         ideas=['institut-de-beaute', 'ecole-privee', 'immobilier', 'salle-de-sport'],
         faq=[("Travaillez-vous avec des entreprises à Témara ?", "Oui. Nous accompagnons les entreprises de Témara, Harhoura et Skhirat, en visio, par téléphone ou en rendez-vous, comme pour Rabat et Salé."),
              ("Combien coûte un site web à Témara ?", "Les mêmes prix pour toute la région : landing page {{prix:landing}} MAD, Site Vitrine {{prix:vitrine}} MAD, Site sur mesure dès {{prix:ecommerce}} MAD, Pack Premium dès {{prix:premium}} MAD, avec facilités de paiement."),
              ("Pouvez-vous m'aider à apparaître sur Google Maps à Témara ?", "Oui. On optimise votre fiche Google Business Profile, vos horaires, vos photos et vos avis, et on relie votre site à votre fiche pour le référencement local.")]),
    dict(slug='maroc', name='Maroc', at='au Maroc', wiki='maroc', kind='Country',
         lead="De Kénitra à Casablanca, de Tanger à Agadir : AMweb crée des sites web, des boutiques en ligne et des applications pour les entreprises de tout le Maroc, avec des prix affichés dès {{prix:landing}} MAD.",
         local=f"""<p>Notre studio est à Kénitra, mais la plupart de nos projets avancent à distance. Un premier appel en visio pour comprendre votre activité, des maquettes à valider en ligne, un suivi sur WhatsApp et une mise en ligne sans que vous ayez à vous déplacer : c'est ainsi que nous travaillons avec des clients à Casablanca, Tanger, Marrakech, Fès, Meknès ou Agadir.</p>
<p>Les prix sont les mêmes partout, affichés sur notre page d'offres, avec des facilités de paiement. Vous savez ce que vous payez avant de commencer.</p>""",
         market="""<p>À l'échelle du Maroc, nos clients sont souvent des boutiques en ligne qui livrent dans tout le pays, avec paiement à la livraison et suivi des commandes sur WhatsApp, des marques qui vendent déjà sur Instagram et veulent leur propre site, et des hôtels ou riads qui visent une clientèle étrangère dans plusieurs langues.</p>
<p>On accompagne aussi des centres de formation, des cabinets et des PME de services qui travaillent avec des clients dans plusieurs villes. Pour tous, le site doit être rapide sur mobile, clair sur les prix et bien référencé sur les recherches de leur ville comme sur les recherches nationales.</p>""",
         ideas=['parapharmacie', 'boutique-vetements', 'hotel-riad', 'centre-de-formation'],
         faq=[("Travaillez-vous avec des entreprises partout au Maroc ?", "Oui. Le studio est à Kénitra et nous travaillons à distance avec des entreprises de tout le Maroc : visio, maquettes en ligne, suivi sur WhatsApp et mise en ligne sans déplacement."),
              ("Combien coûte un site web au Maroc avec AMweb ?", "Les mêmes prix partout : landing page {{prix:landing}} MAD, Site Vitrine {{prix:vitrine}} MAD, Site sur mesure dès {{prix:ecommerce}} MAD, Pack Premium dès {{prix:premium}} MAD, avec facilités de paiement."),
              ("Pouvez-vous créer une boutique en ligne qui livre dans tout le Maroc ?", "Oui. Le Site sur mesure gère le catalogue, le paiement à la livraison ou par carte, les zones et les frais de livraison, et les commandes arrivent aussi sur WhatsApp.")]),
]


def city_page(c):
    import metiers, leads
    name = c['name']
    at = c.get('at', 'à ' + name)                      # "à Rabat", "au Maroc"
    others = [x for x in CITIES if x['slug'] != c['slug']]
    def place(x): return x.get('at', 'à ' + x['name'])
    other_links = ', '.join(f'<a href="creation-site-web-{x["slug"]}.html">{x["name"] if x.get("kind") != "Country" else "partout au Maroc"}</a>' for x in others)
    art = {'kenitra': 'about', 'rabat': 'web', 'temara': 'marketing', 'maroc': 'apps'}.get(c['slug'], 'seo')
    main = f'''
    <section class="page-head page-head--city" aria-labelledby="city-title">
      <div class="wrap page-head-grid">
        <div>
          {crumbs([('Accueil', 'index.html'), (f'Création site web {name}', None)], '')}
          <h1 class="page-title display" id="city-title">Création de site web {at.split(' ')[0]} <span class="accent">{name}</span>.</h1>
          <p class="lead">{c['lead']}</p>
          <div class="hero-actions" style="margin-top:32px">
            <a href="index.html#contact" class="btn btn-primary magnetic">Démarrer un projet <i class="ph ph-arrow-right" aria-hidden="true"></i></a>
            <a href="offres.html" class="btn btn-ghost magnetic">Voir les offres</a>
          </div>
        </div>
        <figure class="page-art"><div class="art"><img src="assets/img/art/{art}.webp" alt="Création de site web {at}, illustration 3D AMweb" width="1200" height="1400" decoding="async" /></div></figure>
      </div>
    </section>

    <section class="section" aria-labelledby="local-title" style="padding-top:clamp(40px,6vw,80px)">
      <div class="wrap split-text">
        <h2 class="h2 display" id="local-title">Un studio web proche de vous.</h2>
        <div class="prose">{c['local']}
          <p>En savoir plus sur {W(c['wiki'], name)}.</p>
        </div>
      </div>
    </section>

    <section class="section" aria-labelledby="svc-title" style="padding-top:0">
      <div class="wrap">
        <h2 class="h2 display" id="svc-title" style="margin-bottom:clamp(32px,5vw,56px)">Ce qu'on crée pour les entreprises {'du Maroc' if c.get('kind') == 'Country' else 'de ' + name}.</h2>
        <div class="inc-grid">
          <div class="inc-item"><span class="inc-ico" aria-hidden="true"><i class="ph ph-browser"></i></span><h3>Sites vitrines</h3><p>Un site clair et rapide qui présente votre activité et vous apporte des demandes.</p></div>
          <div class="inc-item"><span class="inc-ico" aria-hidden="true"><i class="ph ph-shopping-cart"></i></span><h3>Boutiques en ligne</h3><p>Catalogue, panier, paiement et tableau de bord pour vendre 24h/24.</p></div>
          <div class="inc-item"><span class="inc-ico" aria-hidden="true"><i class="ph ph-squares-four"></i></span><h3>Applications et CRM</h3><p>Des outils sur mesure pour gérer vos clients, vos ventes et votre équipe.</p></div>
          <div class="inc-item"><span class="inc-ico" aria-hidden="true"><i class="ph ph-magnifying-glass"></i></span><h3>SEO local</h3><p>Fiche Google Business, pages optimisées et suivi pour être trouvé {at}.</p></div>
          <div class="inc-item"><span class="inc-ico" aria-hidden="true"><i class="ph ph-megaphone"></i></span><h3>Marketing digital</h3><p>Campagnes Instagram, TikTok, Facebook et Google Ads qui ciblent votre zone.</p></div>
          <div class="inc-item"><span class="inc-ico" aria-hidden="true"><i class="ph ph-hand-coins"></i></span><h3>Facilités de paiement</h3><p>Réglez en plusieurs fois, selon un échéancier défini ensemble.</p></div>
        </div>
      </div>
    </section>

    <section class="section" aria-labelledby="market-title" style="padding-top:0">
      <div class="wrap split-text">
        <h2 class="h2 display" id="market-title">Les entreprises qu'on accompagne {at}.</h2>
        <div class="prose">{c['market']}
          <p>Des exemples par métier : {metiers.links_for(c['ideas'])}.</p>
        </div>
      </div>
    </section>

    <section class="section" aria-labelledby="prices-title" style="padding-top:0">
      <div class="wrap">
        <h2 class="h2 display" id="prices-title" style="margin-bottom:clamp(32px,5vw,56px)">Des prix clairs, {at} comme ailleurs.</h2>
        <div class="prose-prices prose-prices--wide">
          <a href="offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 page sur mesure, livrée en 24 h maximum</small></a>
          <a href="offres.html#vitrine"><span>Site Vitrine</span><strong>{{prix:vitrine}} MAD</strong><small>3 pages sur mesure, SEO de base, hébergement 1 an</small></a>
          <a href="offres.html#ecommerce"><span>Site sur mesure</span><strong>dès {{prix:ecommerce}} MAD</strong><small>Boutique en ligne ou fonctionnalités au choix, SEO avancé</small></a>
          <a href="offres.html#premium"><span>Pack Premium</span><strong>dès {{prix:premium}} MAD</strong><small>Application, CRM, SEO avancé, défini en rendez-vous</small></a>
        </div>
      </div>
    </section>
{faq_html(c['faq'], f'Questions fréquentes {at}.')}
{leads.guide_block()}

    <section class="section" aria-labelledby="more-title" style="padding-top:0">
      <div class="wrap">
        <div class="cta-band">
          <div class="cta-band-mark" aria-hidden="true"><svg viewBox="0 0 182 96"><use href="#lg-mark"/></svg></div>
          <div style="position:relative">
            <h2 class="h2 display" id="more-title">Audit gratuit de votre site en 48h.</h2>
            <p>Découvrez ce qui vous fait perdre des clients {at}. Premier retour sous 2 h, du lundi au samedi, sur WhatsApp, sans engagement.</p>
          </div>
          <div class="cta-band-actions" style="position:relative">
            <a href="index.html#audit" class="btn btn-primary magnetic">Recevoir mon audit <i class="ph ph-arrow-right" aria-hidden="true"></i></a>
            {leads.visio_btn()}
          </div>
        </div>
        <p class="related-links">Nous intervenons aussi : {other_links}. Lisez nos <a href="conseils.html">conseils pour réussir en ligne</a>.{metiers.city_links_html()}</p>
      </div>
    </section>'''
    path = f"creation-site-web-{c['slug']}.html"
    where = 'à Kénitra' if c['slug'] == 'kenitra' else f'pour les entreprises de {name}'
    schema = {"@context": "https://schema.org", "@graph": [
        {"@type": "WebPage", "@id": BASE + path + "#webpage", "url": BASE + path, "inLanguage": "fr-MA",
         "name": f"Création de site web {at}", "isPartOf": {"@id": BASE + "#website"},
         "about": {"@id": BASE + path + "#service"}, "primaryImageOfPage": BASE + "assets/img/og-image.jpg"},
        {"@type": "Service", "@id": BASE + path + "#service", "name": f"Création de site web {at}",
         "alternateName": [f"Agence web {name}", f"Création site internet {name}", f"Agence de création de site web {name}"],
         "serviceType": ["Création de site web", "Agence web", "Site e-commerce", "Application web", "CRM sur mesure", "Référencement SEO local"],
         "provider": ORG,
         "areaServed": ([{"@type": "Country", "name": "Maroc", "sameAs": WIKI['maroc'][0]}] if c.get('kind') == 'Country' else
                        [{"@type": "City", "name": name, "sameAs": WIKI[c['wiki']][0]},
                         {"@type": "AdministrativeArea", "name": "Rabat-Salé-Kénitra"}]),
         "description": f"Création de site web {at} par AMweb, agence web basée à Kénitra : sites vitrines, boutiques en ligne, applications, CRM, SEO local et marketing digital, avec des prix affichés et des facilités de paiement.",
         "availableChannel": {"@type": "ServiceChannel", "servicePhone": "+212780611376", "availableLanguage": ["fr", "ar", "en"]},
         "offers": [{"@type": "Offer", "name": "Landing page", "price": "{{prixnum:landing}}", "priceCurrency": "MAD", "url": BASE + "offres.html#landing"},
                    {"@type": "Offer", "name": "Site Vitrine", "price": "{{prixnum:vitrine}}", "priceCurrency": "MAD", "url": BASE + "offres.html#vitrine"},
                    {"@type": "AggregateOffer", "name": "Site sur mesure", "lowPrice": "{{prixnum:ecommerce}}", "priceCurrency": "MAD", "url": BASE + "offres.html#ecommerce"},
                    {"@type": "AggregateOffer", "name": "Pack Premium", "lowPrice": "{{prixnum:premium}}", "priceCurrency": "MAD", "url": BASE + "offres.html#premium"}]},
        faq_schema(c['faq']),
        crumbs_schema([('Accueil', ''), (f'Création site web {name}', path)])]}
    title = f"Création site web {name} : sites dès {{{{prix:landing}}}} MAD | AMweb"
    desc = f"Création de site web {at} : landing page {{{{prix:landing}}}} MAD, site vitrine {{{{prix:vitrine}}}} MAD, boutiques en ligne, applications, SEO local. Studio AMweb, Kénitra."
    kw = (f"agence web {name}, création site web {name}, création site internet {name}, meilleure agence web {name}, agence digitale {name}, "
          f"site e-commerce {name}, développeur web {name}, SEO {name}, référencement {name}, agence web Maroc")
    return path, shell(main, schema, 'city'), title, desc, kw


# =====================================================================
# LEGAL PAGES
# =====================================================================
TODO = '<mark class="todo">à compléter</mark>'


def legal_pages():
    ml = f'''
    <section class="page-head" aria-labelledby="ml-title">
      <div class="wrap">
        {crumbs([('Accueil', 'index.html'), ('Mentions légales', None)], '')}
        <h1 class="page-title display" id="ml-title">Mentions légales.</h1>
        <p class="lead">Dernière mise à jour : {DATE_FR}.</p>
      </div>
    </section>
    <section class="section" style="padding-top:clamp(32px,5vw,64px)">
      <div class="wrap"><div class="legal prose">
        <h2>Éditeur du site</h2>
        <p>Le site amweb.ma est édité par <strong>AMweb</strong>, studio web et digital.</p>
        <ul>
          <li>Localisation : Kénitra, Maroc</li>
          <li>Email : <a href="mailto:contact@amweb.ma">contact@amweb.ma</a></li>
          <li>Signaler un problème sur le site : <a href="mailto:support@amweb.ma">support@amweb.ma</a></li>
          <li>Téléphone et WhatsApp : <a href="https://wa.me/212780611376">+212 780 611 376</a></li>
        </ul>
        <h2>Hébergement</h2>
        <p>Le site est hébergé par <strong>Vercel Inc.</strong>, 440 N Barranca Avenue #4133, Covina, CA 91723, États-Unis. Site : <a href="https://vercel.com" target="_blank" rel="noopener noreferrer">vercel.com</a>.</p>
        <h2>Propriété intellectuelle</h2>
        <p>L'ensemble des contenus de ce site (textes, logo, illustrations 3D, mise en page) est la propriété d'AMweb, sauf mention contraire. Toute reproduction sans autorisation écrite est interdite.</p>
        <p>Composants tiers utilisés sous licence : polices Unbounded, Geist, JetBrains Mono, Noto Kufi Arabic et IBM Plex Sans Arabic (licence SIL Open Font), icônes Phosphor (licence MIT), bibliothèques GSAP et Lenis.</p>
        <h2>Liens externes</h2>
        <p>Le site contient des liens vers des sites tiers (Wikipédia, Google, DataReportal...). AMweb n'est pas responsable de leur contenu.</p>
        <h2>Données personnelles</h2>
        <p>Voir notre <a href="confidentialite.html">politique de confidentialité</a>.</p>
      </div></div>
    </section>'''
    conf = f'''
    <section class="page-head" aria-labelledby="pc-title">
      <div class="wrap">
        {crumbs([('Accueil', 'index.html'), ('Confidentialité', None)], '')}
        <h1 class="page-title display" id="pc-title">Politique de confidentialité.</h1>
        <p class="lead">Comment AMweb traite vos données personnelles, conformément à la loi 09-08 relative à la protection des personnes physiques à l'égard du traitement des données à caractère personnel. Dernière mise à jour : {DATE_FR}.</p>
      </div>
    </section>
    <section class="section" style="padding-top:clamp(32px,5vw,64px)">
      <div class="wrap"><div class="legal prose">
        <h2>Responsable du traitement</h2>
        <p>AMweb, Kénitra, Maroc. Contact : <a href="mailto:contact@amweb.ma">contact@amweb.ma</a>.</p>
        <h2>Données collectées</h2>
        <ul>
          <li><strong>Formulaires</strong> (contact, audit gratuit, rendez-vous, questions) : nom, prénom, email, téléphone, adresse, entreprise, site web et votre message. Ces informations sont enregistrées dans notre espace de gestion sécurisé, accessible uniquement à l'équipe AMweb. Si l'envoi échoue, le site vous propose de nous écrire via WhatsApp avec le même message.</li>
          <li><strong>Mesure d'audience</strong> : si vous l'acceptez, Google Analytics collecte des données de navigation (pages vues, appareil, ville approximative) de façon agrégée, et Microsoft Clarity enregistre de façon anonyme les clics, les mouvements de souris et le défilement pour nous aider à améliorer les pages. Les champs de formulaire sont masqués.</li>
          <li><strong>Protection contre les abus</strong> : une empreinte anonymisée de votre adresse IP est conservée avec chaque demande pour limiter les envois automatiques. L'adresse IP elle-même n'est pas enregistrée.</li>
          <li><strong>Stockage local de votre navigateur</strong> : votre choix de thème, votre choix concernant les cookies et le brouillon du formulaire de contact. Ces données restent sur votre appareil.</li>
        </ul>
        <h2>Finalités</h2>
        <p>Répondre à vos demandes, établir des devis, organiser des rendez-vous, améliorer le site et mesurer son audience.</p>
        <h2>Base légale et consentement</h2>
        <p>Les données des formulaires sont traitées avec votre consentement, au moment où vous choisissez de nous écrire. Les cookies de mesure d'audience ne sont activés qu'après votre accord. Vous pouvez modifier votre choix à tout moment : <button type="button" class="link-inline" data-consent-open>gérer les cookies</button>.</p>
        <h2>Destinataires et transferts</h2>
        <p>Vos demandes sont réservées à AMweb et ne sont jamais revendues. Pour fonctionner, le site s'appuie sur des prestataires techniques : Vercel (hébergement du site), Supabase (base de données, serveurs situés dans l'Union européenne), Brevo (notification de vos demandes par email) et, si vous nous écrivez sur WhatsApp, Meta. La mesure d'audience utilise Google Analytics (Google) et Microsoft Clarity (Microsoft). Ces services peuvent traiter des données hors du Maroc, selon leurs propres politiques de confidentialité.</p>
        <h2>Durée de conservation</h2>
        <p>Les demandes et les échanges sont conservés le temps nécessaire au suivi de votre demande et de la relation commerciale, puis supprimés. Les données de mesure d'audience sont conservées selon les paramètres de Google Analytics et de Microsoft Clarity.</p>
        <h2>Vos droits</h2>
        <p>Conformément à la loi 09-08, vous disposez d'un droit d'accès, de rectification et d'opposition au traitement de vos données. Pour l'exercer, écrivez-nous à <a href="mailto:contact@amweb.ma">contact@amweb.ma</a>. Vous pouvez également adresser une réclamation à la {X('cndp', 'CNDP')}.</p>
      </div></div>
    </section>'''
    out = []
    out.append(('mentions-legales.html', shell(ml, {"@context": "https://schema.org", "@type": "WebPage", "name": "Mentions légales AMweb", "url": BASE + "mentions-legales.html"}, 'legal', robots='noindex, follow'),
                'Mentions légales | AMweb', "Mentions légales du site amweb.ma, studio web et digital à Kénitra.", ''))
    out.append(('confidentialite.html', shell(conf, {"@context": "https://schema.org", "@type": "WebPage", "name": "Politique de confidentialité AMweb", "url": BASE + "confidentialite.html"}, 'legal'),
                'Politique de confidentialité (loi 09-08) | AMweb', "Comment AMweb traite vos données personnelles : formulaires, hébergement, mesure d'audience, cookies et vos droits selon la loi 09-08.", ''))
    return out


PAGES_FR = []


def build(fr_page):
    """French-only pages: city pages, trade pages (metiers.py) and legal pages (Conseils articles come from build/articles.py)."""
    PAGES_FR.clear()
    import metiers
    jobs = [city_page(c) for c in CITIES] + metiers.pages() + legal_pages()
    for path, tpl, title, desc, kw in jobs:
        page = 'city' if path.startswith('creation') else 'legal'
        fr_page(path, page, tpl, title, desc, kw)
        PAGES_FR.append(path)
