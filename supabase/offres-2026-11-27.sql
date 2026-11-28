-- AMweb, 2026-11-27: new prices and offers + article texts updated to the new offer names.
-- Landing page 280 MAD (24 h max), Site Vitrine 1 200 MAD, Site sur mesure dès 4 999 MAD (ex Site E-commerce),
-- Pack Premium dès 8 499 MAD (ex Site Premium), Système de fidélité 189 MAD / trimestre (installation gratuite).
-- Run once in Supabase > SQL Editor, then click "Publier" in the admin.

-- 1. Allow the two new offers
alter table public.offres drop constraint if exists offres_id_check;
alter table public.offres add constraint offres_id_check check (id in ('landing', 'vitrine', 'ecommerce', 'premium', 'maintenance', 'fidelite'));

-- 2. Prices
insert into public.offres (id, prix, duree_fr, duree_en, duree_ar) values ($amw$landing$amw$, 280, $amw$24 h maximum$amw$, $amw$24 hours max$amw$, $amw$24 ساعة كحد أقصى$amw$) on conflict (id) do update set prix = excluded.prix, duree_fr = excluded.duree_fr, duree_en = excluded.duree_en, duree_ar = excluded.duree_ar, updated_at = now();
insert into public.offres (id, prix, duree_fr, duree_en, duree_ar) values ($amw$vitrine$amw$, 1200, $amw$1 à 2 semaines$amw$, $amw$1 to 2 weeks$amw$, $amw$1 إلى 2 أسابيع$amw$) on conflict (id) do update set prix = excluded.prix, duree_fr = excluded.duree_fr, duree_en = excluded.duree_en, duree_ar = excluded.duree_ar, updated_at = now();
insert into public.offres (id, prix, duree_fr, duree_en, duree_ar) values ($amw$ecommerce$amw$, 4999, $amw$3 à 4 semaines$amw$, $amw$3 to 4 weeks$amw$, $amw$3 إلى 4 أسابيع$amw$) on conflict (id) do update set prix = excluded.prix, duree_fr = excluded.duree_fr, duree_en = excluded.duree_en, duree_ar = excluded.duree_ar, updated_at = now();
insert into public.offres (id, prix, duree_fr, duree_en, duree_ar) values ($amw$premium$amw$, 8499, null, null, null) on conflict (id) do update set prix = excluded.prix, duree_fr = excluded.duree_fr, duree_en = excluded.duree_en, duree_ar = excluded.duree_ar, updated_at = now();
insert into public.offres (id, prix, duree_fr, duree_en, duree_ar) values ($amw$maintenance$amw$, null, null, null, null) on conflict (id) do update set prix = excluded.prix, duree_fr = excluded.duree_fr, duree_en = excluded.duree_en, duree_ar = excluded.duree_ar, updated_at = now();
insert into public.offres (id, prix, duree_fr, duree_en, duree_ar) values ($amw$fidelite$amw$, 189, null, null, null) on conflict (id) do update set prix = excluded.prix, duree_fr = excluded.duree_fr, duree_en = excluded.duree_en, duree_ar = excluded.duree_ar, updated_at = now();

-- 3. Article texts that named the old offers (only the changed fields)
update public.articles set corps = $amw$<h2 id="trois-familles">Les trois grandes familles de sites</h2>
<p>Un <a href="https://fr.wikipedia.org/wiki/Site_web" target="_blank" rel="noopener">site web</a> n'est pas un produit standard. Avant de parler prix, il faut savoir dans quelle catégorie se trouve votre projet.</p>
<ul>
<li><strong>Le site vitrine</strong> présente votre activité : qui vous êtes, ce que vous proposez, comment vous contacter. C'est le point de départ de la plupart des commerces, cabinets et artisans.</li>
<li><strong>Le site e-commerce</strong> vend directement en ligne : catalogue, panier, paiement, gestion des commandes depuis un tableau de bord.</li>
<li><strong>La solution sur mesure</strong> va plus loin : application web ou mobile, CRM, espace client, automatisations. Elle se construit autour de votre façon de travailler.</li>
</ul>

<h2 id="ce-qui-fait-varier">Ce qui fait varier le prix</h2>
<p>Deux sites qui se ressemblent à l'écran peuvent avoir des coûts très différents. Les principaux facteurs :</p>
<ol>
<li><strong>Le nombre de pages et de contenus.</strong> Trois pages bien écrites ne demandent pas le même travail qu'un catalogue de cent produits.</li>
<li><strong>Les fonctionnalités.</strong> Formulaire, réservation, paiement en ligne, espace membre, multilingue : chaque brique ajoute du développement et des tests.</li>
<li><strong>Le design.</strong> Un modèle adapté coûte moins cher qu'une identité dessinée sur mesure, avec animations et parcours étudiés.</li>
<li><strong>Le référencement.</strong> Un site doit être pensé pour Google dès le départ (structure, vitesse, contenus). C'est ce qu'on appelle l'<a href="https://fr.wikipedia.org/wiki/Optimisation_pour_les_moteurs_de_recherche" target="_blank" rel="noopener">optimisation pour les moteurs de recherche</a>.</li>
<li><strong>L'accompagnement.</strong> Hébergement, formation, support et maintenance après la mise en ligne.</li>
</ol>

<h2 id="couts-caches">Les coûts cachés à surveiller</h2>
<p>Un devis bas peut cacher des frais qui arrivent plus tard. Avant de signer, vérifiez toujours :</p>
<ul>
<li><strong>Le nom de domaine et l'hébergement</strong> : sont-ils inclus, et pour combien de temps ? Qui en est propriétaire ?</li>
<li><strong>La maintenance</strong> : mises à jour, sécurité, sauvegardes. Un site non entretenu ralentit et devient vulnérable.</li>
<li><strong>Les modifications</strong> : pouvez-vous changer vous-même un prix ou une photo, ou faut-il payer chaque intervention ?</li>
<li><strong>Le contenu</strong> : textes et photos sont-ils fournis, ou à votre charge ?</li>
</ul>

<h2 id="nos-prix">Nos prix chez AMweb</h2>
<p>Chez AMweb, on affiche nos tarifs clairement, avec des <strong>facilités de paiement</strong> sur toutes les formules :</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 page sur mesure, livrée en 24 h maximum</small></a>
  <a href="../offres.html#vitrine"><span>Site Vitrine</span><strong>{{prix:vitrine}} MAD</strong><small>3 pages sur mesure, SEO de base, hébergement 1 an inclus</small></a>
  <a href="../offres.html#ecommerce"><span>Site sur mesure</span><strong>dès {{prix:ecommerce}} MAD</strong><small>Boutique en ligne ou fonctionnalités au choix, paiement intégré, tableau de bord</small></a>
  <a href="../offres.html#premium"><span>Pack Premium</span><strong>dès {{prix:premium}} MAD</strong><small>Application, CRM, SEO avancé, prix défini en rendez-vous</small></a>
</div>
<p>Vous hésitez entre deux formules ? Notre <a href="../offres.html#finder">simulateur en quatre questions</a> vous recommande la plus adaptée, avec son prix et son délai réels.</p>

<h2 id="bien-choisir">Comment bien choisir</h2>
<p>Le bon budget n'est pas le plus bas, c'est celui qui vous rapporte le plus de clients. Partez de votre objectif (être trouvé, vendre, automatiser), demandez un devis détaillé et comparez ce qui est réellement inclus. Et si vous avez déjà un site, commencez par notre <a href="../index.html#audit">audit gratuit en 48h</a> : il vous dira ce qui mérite vraiment d'être amélioré.</p>$amw$ where slug = $amw$combien-coute-un-site-web-au-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="definitions">Deux outils, deux missions</h2>
<p><strong>Le site vitrine</strong> sert à présenter et à rassurer. Il montre vos services, vos réalisations, vos horaires, et pousse le visiteur à vous appeler, vous écrire sur WhatsApp ou passer vous voir.</p>
<p><strong>Le site e-commerce</strong> sert à vendre. Il ajoute un catalogue, un panier, un paiement et un tableau de bord pour gérer les commandes. C'est ce que Wikipédia appelle le <a href="https://fr.wikipedia.org/wiki/Commerce_en_ligne" target="_blank" rel="noopener">commerce en ligne</a> : l'échange de biens et de services par Internet.</p>

<h2 id="quand-vitrine">Quand choisir un site vitrine</h2>
<ul>
<li>Vous vendez un <strong>service</strong> (cabinet, agence, artisan, clinique, école, restaurant).</li>
<li>Vos ventes se concluent au téléphone, sur WhatsApp ou en boutique.</li>
<li>Vous voulez d'abord <strong>exister sur Google</strong> et inspirer confiance.</li>
</ul>
<p>Chez AMweb, le <a href="../offres.html#vitrine">Site Vitrine</a> coûte {{prix:vitrine}} MAD pour 3 pages sur mesure, livré en {{duree:vitrine}}.</p>

<h2 id="quand-ecommerce">Quand choisir un site e-commerce</h2>
<ul>
<li>Vous vendez des <strong>produits</strong> avec des prix fixes.</li>
<li>Vous recevez beaucoup de demandes répétitives (« c'est combien ? », « il reste la taille M ? »).</li>
<li>Vous voulez vendre <strong>24h/24</strong>, même quand la boutique est fermée.</li>
</ul>
<p>Le <a href="../offres.html#ecommerce">Site sur mesure</a> AMweb démarre à {{prix:ecommerce}} MAD : pages illimitées, paiement intégré, tableau de bord et SEO avancé.</p>

<h2 id="hybride">La solution intermédiaire, très utilisée au Maroc</h2>
<p>Beaucoup de commerces marocains démarrent avec un catalogue en ligne et une commande par WhatsApp, puis passent au paiement en ligne quand le volume augmente. C'est une bonne stratégie : vous testez la demande sans tout construire dès le premier jour. Dans tous les cas, votre site doit être parfaitement lisible sur téléphone : c'est le principe du <a href="https://fr.wikipedia.org/wiki/Site_web_r%C3%A9actif" target="_blank" rel="noopener">site web réactif</a>.</p>

<h2 id="methode">La méthode en trois questions</h2>
<ol>
<li>Vos clients peuvent-ils acheter sans vous parler ? Si oui, pensez e-commerce.</li>
<li>Avez-vous plus de 3 pages de contenu à présenter ? Si oui, comparez les deux formules.</li>
<li>Avez-vous besoin d'outils spécifiques (CRM, espace client, application) ? Alors regardez le <a href="../offres.html#premium">Pack Premium</a>.</li>
</ol>
<p>Pour aller plus vite, faites le test avec notre <a href="../offres.html#finder">simulateur de forfait</a> : quatre questions, une recommandation claire.</p>$amw$, faq = $amw$[["Quelle est la différence entre un site vitrine et un site e-commerce ?", "Le site vitrine présente votre activité et pousse le visiteur à vous contacter. Le site e-commerce permet d'acheter directement en ligne avec un panier et un paiement."], ["Peut-on transformer un site vitrine en site e-commerce plus tard ?", "Oui. On peut démarrer avec un site vitrine et passer au Site sur mesure quand vous êtes prêt à vendre en ligne."]]$amw$::jsonb where slug = $amw$site-vitrine-ou-e-commerce$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="definition">Un CRM, c'est quoi ?</h2>
<p>Un CRM (Customer Relationship Management), en français <a href="https://fr.wikipedia.org/wiki/Gestion_de_la_relation_client" target="_blank" rel="noopener">gestion de la relation client</a>, est un outil qui centralise tout ce qui concerne vos clients et prospects : coordonnées, échanges, devis, commandes, relances.</p>

<h2 id="signes">Les signes que vous en avez besoin</h2>
<ul>
<li>Vous perdez des demandes parce qu'elles arrivent par trop de canaux (téléphone, WhatsApp, Instagram, formulaire).</li>
<li>Vous ne savez pas combien de devis sont en attente, ni lesquels relancer.</li>
<li>Plusieurs personnes de l'équipe répondent aux clients sans voir l'historique.</li>
<li>Vous voulez des chiffres : d'où viennent vos clients, combien vous rapporte chaque source.</li>
</ul>

<h2 id="benefices">Ce qu'un CRM change au quotidien</h2>
<ol>
<li><strong>Tout au même endroit</strong> : chaque client a sa fiche, avec l'historique complet.</li>
<li><strong>Aucune relance oubliée</strong> : rappels automatiques pour les devis et les rendez-vous.</li>
<li><strong>Une équipe alignée</strong> : chacun voit où en est chaque dossier.</li>
<li><strong>Des décisions basées sur des chiffres</strong> : tableaux de bord simples et lisibles.</li>
</ol>

<h2 id="marche-ou-mesure">CRM du marché ou CRM sur mesure ?</h2>
<p>Les CRM prêts à l'emploi conviennent à beaucoup d'entreprises, mais ils imposent leur logique, souvent en anglais, avec un abonnement par utilisateur. Un CRM <strong>sur mesure</strong> s'adapte à votre métier : vos étapes de vente, vos documents, vos rôles, en français ou en arabe. Il se connecte directement à votre site web (chaque formulaire crée une fiche) et à vos outils existants.</p>

<h2 id="connecter">Le connecter à votre site et à WhatsApp</h2>
<p>La vraie puissance arrive quand le CRM est relié à vos canaux : une demande sur votre site crée automatiquement une fiche, un message de confirmation part, et la relance est programmée. Résultat : moins de saisie, plus de réactivité.</p>

<h2 id="prix">Combien ça coûte ?</h2>
<p>Chez AMweb, les CRM et applications sur mesure font partie du <a href="../offres.html#premium">Pack Premium</a>, à partir de {{prix:premium}} MAD. Le prix exact se définit ensemble lors d'un rendez-vous, selon vos besoins, avec des facilités de paiement. Découvrez aussi notre expertise <a href="../index.html#services">Applications &amp; CRM</a>.</p>$amw$, faq = $amw$[["Qu'est-ce qu'un CRM ?", "Un CRM (gestion de la relation client) est un outil qui centralise les informations sur vos clients et prospects : coordonnées, échanges, devis, commandes et relances."], ["Combien coûte un CRM sur mesure au Maroc ?", "Chez AMweb, les CRM sur mesure font partie du Pack Premium, à partir de {{prix:premium}} MAD. Le prix exact est défini lors d'un rendez-vous selon vos besoins."]]$amw$::jsonb where slug = $amw$crm-pme-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="produits">Commencez par vos produits</h2>
<p>Les meilleures boutiques démarrent avec une offre claire : quelques produits phares bien présentés valent mieux qu'un catalogue immense mal décrit. Chaque fiche produit doit avoir de vraies photos, un prix, une description précise et les délais de livraison.</p>

<h2 id="paiement">Les moyens de paiement</h2>
<ul>
<li><strong>Le paiement par carte</strong> : au Maroc, il passe par une solution de paiement reliée au <a href="https://www.cmi.co.ma/" target="_blank" rel="noopener">Centre Monétique Interbancaire (CMI)</a> ou par un prestataire agréé, via votre banque.</li>
<li><strong>Le paiement à la livraison</strong> : très répandu au Maroc, il rassure les clients qui commandent pour la première fois.</li>
<li><strong>Le virement</strong> : utile pour les commandes importantes ou les clients professionnels.</li>
</ul>
<p>Proposer plusieurs options réduit les abandons de panier. Le <a href="../offres.html#ecommerce">Site sur mesure AMweb</a> intègre le paiement en ligne et s'adapte à ces modes.</p>

<h2 id="livraison">La livraison</h2>
<p>Choisissez un partenaire de livraison fiable qui couvre les villes de vos clients, affichez clairement les frais et les délais, et envoyez un message de suivi. Une livraison bien gérée transforme un premier achat en client fidèle.</p>

<h2 id="regles">Les règles à connaître</h2>
<ul>
<li><strong>Protection du consommateur</strong> : la loi 31-08 encadre la vente à distance, notamment l'information du client et le droit de rétractation.</li>
<li><strong>Données personnelles</strong> : la loi 09-08 impose de protéger les données de vos clients et d'informer sur leur utilisation. La <a href="https://www.cndp.ma/" target="_blank" rel="noopener">CNDP</a> est l'autorité compétente.</li>
<li><strong>Pages obligatoires</strong> : mentions légales, conditions générales de vente, politique de confidentialité.</li>
</ul>
<p>Faites relire vos conditions générales par un professionnel du droit : ce guide ne remplace pas un conseil juridique.</p>

<h2 id="confiance">Ce qui rassure avant l'achat</h2>
<ol>
<li>Un site rapide et impeccable sur mobile ;</li>
<li>des avis clients visibles ;</li>
<li>un numéro WhatsApp pour poser une question ;</li>
<li>des conditions de retour claires ;</li>
<li>un site sécurisé en HTTPS.</li>
</ol>

<h2 id="lancer">Prêt à vous lancer ?</h2>
<p>Le <a href="https://fr.wikipedia.org/wiki/Commerce_en_ligne" target="_blank" rel="noopener">commerce en ligne</a> récompense ceux qui démarrent bien. Notre <a href="../offres.html#ecommerce">Site sur mesure dès {{prix:ecommerce}} MAD</a> comprend boutique complète, paiement intégré, tableau de bord, SEO avancé et support prioritaire, avec des facilités de paiement. Lisez aussi notre comparatif <a href="site-vitrine-ou-e-commerce.html">site vitrine ou e-commerce</a>.</p>$amw$ where slug = $amw$vendre-en-ligne-au-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="trois-familles">The three main types of websites</h2>
<p>A <a href="https://en.wikipedia.org/wiki/Website" target="_blank" rel="noopener">website</a> is not a standard product. Before talking about price, you need to know which category your project belongs to.</p>
<ul>
<li><strong>The showcase website</strong> presents your business: who you are, what you offer, how to reach you. It is the starting point for most shops, practices and craftspeople.</li>
<li><strong>The e-commerce website</strong> sells directly online: catalog, cart, payment and order management from a dashboard.</li>
<li><strong>The custom solution</strong> goes further: web or mobile app, CRM, client area, automations. It is built around the way you work.</li>
</ul>

<h2 id="ce-qui-fait-varier">What drives the price</h2>
<p>Two websites that look alike on screen can cost very different amounts. The main factors:</p>
<ol>
<li><strong>The number of pages and the amount of content.</strong> Three well-written pages do not take the same work as a catalog of a hundred products.</li>
<li><strong>Features.</strong> Contact form, booking, online payment, member area, several languages: each building block adds development and testing.</li>
<li><strong>Design.</strong> An adapted template costs less than a custom-drawn identity with animations and carefully designed user journeys.</li>
<li><strong>Search engine visibility.</strong> A website must be built for Google from day one (structure, speed, content). This is called <a href="https://en.wikipedia.org/wiki/Search_engine_optimization" target="_blank" rel="noopener">search engine optimization</a>.</li>
<li><strong>Support.</strong> Hosting, training, help and maintenance after launch.</li>
</ol>

<h2 id="couts-caches">Hidden costs to watch for</h2>
<p>A low quote can hide fees that show up later. Before signing, always check:</p>
<ul>
<li><strong>Domain name and hosting</strong>: are they included, and for how long? Who owns them?</li>
<li><strong>Maintenance</strong>: updates, security, backups. A website that is not maintained slows down and becomes vulnerable.</li>
<li><strong>Changes</strong>: can you update a price or a photo yourself, or do you pay for every change?</li>
<li><strong>Content</strong>: are texts and photos provided, or up to you?</li>
</ul>

<h2 id="nos-prix">Our prices at AMweb</h2>
<p>At AMweb, our prices are clearly displayed, with <strong>payment plans</strong> on every package:</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 custom page, delivered within 24 hours</small></a>
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>Custom Website</span><strong>from {{prix:ecommerce}} MAD</strong><small>Online store or features of your choice, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Pack</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>
<p>Torn between two packages? Our <a href="../offres.html#finder">four-question simulator</a> recommends the best fit, with its real price and timeline.</p>

<h2 id="bien-choisir">How to choose well</h2>
<p>The right budget is not the lowest one, it is the one that brings you the most clients. Start from your goal (being found, selling, automating), ask for a detailed quote and compare what is really included. If you already have a website, start with our <a href="../index.html#audit">free 48-hour audit</a>: it tells you what is really worth improving.</p>$amw$ where slug = $amw$combien-coute-un-site-web-au-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="definitions">Two tools, two missions</h2>
<p><strong>The showcase website</strong> presents and reassures. It shows your services, your work and your opening hours, and encourages visitors to call you, message you on WhatsApp or drop by.</p>
<p><strong>The e-commerce website</strong> sells. It adds a catalog, a cart, a payment step and a dashboard to manage orders. This is what Wikipedia calls <a href="https://en.wikipedia.org/wiki/E-commerce" target="_blank" rel="noopener">e-commerce</a>: buying and selling goods and services over the Internet.</p>

<h2 id="quand-vitrine">When to choose a showcase website</h2>
<ul>
<li>You sell a <strong>service</strong> (practice, agency, craftsperson, clinic, school, restaurant).</li>
<li>Your sales are closed by phone, on WhatsApp or in store.</li>
<li>You first want to <strong>exist on Google</strong> and build trust.</li>
</ul>
<p>At AMweb, the <a href="../offres.html#vitrine">Showcase Site</a> costs {{prix:vitrine}} MAD for 3 custom pages, delivered in {{duree:vitrine}}.</p>

<h2 id="quand-ecommerce">When to choose an online store</h2>
<ul>
<li>You sell <strong>products</strong> at fixed prices.</li>
<li>You get a lot of repetitive questions ("how much is it?", "do you still have size M?").</li>
<li>You want to sell <strong>24/7</strong>, even when your shop is closed.</li>
</ul>
<p>The AMweb <a href="../offres.html#ecommerce">Custom Website</a> starts at {{prix:ecommerce}} MAD: unlimited pages, integrated payment, dashboard and advanced SEO.</p>

<h2 id="hybride">The in-between option, very common in Morocco</h2>
<p>Many Moroccan businesses start with an online catalog and ordering through WhatsApp, then add online payment as volume grows. It is a good strategy: you test demand without building everything on day one. Either way, your website must be perfectly readable on a phone: that is the principle of <a href="https://en.wikipedia.org/wiki/Responsive_web_design" target="_blank" rel="noopener">responsive web design</a>.</p>

<h2 id="methode">The three-question method</h2>
<ol>
<li>Can your clients buy without talking to you? If so, think e-commerce.</li>
<li>Do you have more than 3 pages of content to present? If so, compare both packages.</li>
<li>Do you need specific tools (CRM, client area, app)? Then look at the <a href="../offres.html#premium">Premium Pack</a>.</li>
</ol>
<p>To decide faster, take the test with our <a href="../offres.html#finder">package simulator</a>: four questions, one clear recommendation.</p>$amw$, faq = $amw$[["What is the difference between a showcase website and an online store?", "A showcase website presents your business and encourages visitors to contact you. An online store lets people buy directly online, with a cart and a payment step."], ["Can a showcase website become an online store later?", "Yes. You can start with a showcase website and move to the Custom Website when you are ready to sell online."]]$amw$::jsonb where slug = $amw$site-vitrine-ou-e-commerce$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="definition">What is a CRM?</h2>
<p>A CRM (<a href="https://en.wikipedia.org/wiki/Customer_relationship_management" target="_blank" rel="noopener">customer relationship management</a>) is a tool that centralizes everything about your clients and prospects: contact details, conversations, quotes, orders and follow-ups.</p>

<h2 id="signes">Signs that you need one</h2>
<ul>
<li>You lose requests because they come through too many channels (phone, WhatsApp, Instagram, forms).</li>
<li>You do not know how many quotes are pending, or which ones to follow up.</li>
<li>Several people on the team answer clients without seeing the history.</li>
<li>You want numbers: where your clients come from, and how much each source brings in.</li>
</ul>

<h2 id="benefices">What a CRM changes day to day</h2>
<ol>
<li><strong>Everything in one place</strong>: each client has a profile with the full history.</li>
<li><strong>No forgotten follow-ups</strong>: automatic reminders for quotes and appointments.</li>
<li><strong>An aligned team</strong>: everyone sees where each file stands.</li>
<li><strong>Decisions based on numbers</strong>: simple, readable dashboards.</li>
</ol>

<h2 id="marche-ou-mesure">Off-the-shelf or custom CRM?</h2>
<p>Ready-made CRMs suit many businesses, but they impose their own logic, often in English only, with a per-user subscription. A <strong>custom</strong> CRM adapts to your trade: your sales steps, your documents, your roles, in French or Arabic. It connects directly to your website (every form creates a client profile) and to the tools you already use.</p>

<h2 id="connecter">Connect it to your website and WhatsApp</h2>
<p>The real power comes when the CRM is linked to your channels: a request on your website automatically creates a profile, a confirmation message goes out, and the follow-up is scheduled. The result: less data entry, more responsiveness.</p>

<h2 id="prix">How much does it cost?</h2>
<p>At AMweb, custom CRMs and apps are part of the <a href="../offres.html#premium">Premium Pack</a>, from {{prix:premium}} MAD. The exact price is set together during a meeting, based on your needs, with payment plans. See also our <a href="../index.html#services">Apps &amp; CRM</a> expertise.</p>$amw$, faq = $amw$[["What is a CRM?", "A CRM (customer relationship management) is a tool that centralizes information about your clients and prospects: contact details, conversations, quotes, orders and follow-ups."], ["How much does a custom CRM cost in Morocco?", "At AMweb, custom CRMs are part of the Premium Pack, from {{prix:premium}} MAD. The exact price is set during a meeting based on your needs."]]$amw$::jsonb where slug = $amw$crm-pme-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="produits">Start with your products</h2>
<p>The best stores start with a clear offer: a few well-presented best-sellers beat a huge, poorly described catalog. Every product page needs real photos, a price, a precise description and delivery times.</p>

<h2 id="paiement">Payment methods</h2>
<ul>
<li><strong>Card payment</strong>: in Morocco, it goes through a payment solution connected to the <a href="https://www.cmi.co.ma/" target="_blank" rel="noopener">Centre Monétique Interbancaire (CMI)</a> or through an approved provider, via your bank.</li>
<li><strong>Cash on delivery</strong>: very common in Morocco, it reassures clients who order for the first time.</li>
<li><strong>Bank transfer</strong>: useful for large orders or business clients.</li>
</ul>
<p>Offering several options reduces abandoned carts. The <a href="../offres.html#ecommerce">AMweb Custom Website</a> includes online payment and adapts to these methods.</p>

<h2 id="livraison">Delivery</h2>
<p>Choose a reliable delivery partner that covers your clients' cities, clearly show fees and timelines, and send a tracking message. Well-handled delivery turns a first purchase into a loyal client.</p>

<h2 id="regles">Rules to know</h2>
<ul>
<li><strong>Consumer protection</strong>: Law 31-08 governs distance selling, including the information given to the client and the right of withdrawal.</li>
<li><strong>Personal data</strong>: Law 09-08 requires you to protect your clients' data and to explain how it is used. The <a href="https://www.cndp.ma/" target="_blank" rel="noopener">CNDP</a> is the competent authority.</li>
<li><strong>Required pages</strong>: legal notice, terms and conditions of sale, privacy policy.</li>
</ul>
<p>Have your terms of sale reviewed by a legal professional: this guide does not replace legal advice.</p>

<h2 id="confiance">What reassures before buying</h2>
<ol>
<li>A fast website that works perfectly on mobile;</li>
<li>visible client reviews;</li>
<li>a WhatsApp number to ask a question;</li>
<li>clear return conditions;</li>
<li>a secure HTTPS website.</li>
</ol>

<h2 id="lancer">Ready to launch?</h2>
<p><a href="https://en.wikipedia.org/wiki/E-commerce" target="_blank" rel="noopener">E-commerce</a> rewards those who start well. Our <a href="../offres.html#ecommerce">Custom Website from {{prix:ecommerce}} MAD</a> includes a complete store, integrated payment, a dashboard, advanced SEO and priority support, with payment plans. Read also our comparison <a href="site-vitrine-ou-e-commerce.html">showcase website or online store</a>.</p>$amw$ where slug = $amw$vendre-en-ligne-au-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="trois-familles">الأنواع الثلاثة الكبرى للمواقع</h2>
<p><a href="https://ar.wikipedia.org/wiki/%D9%85%D9%88%D9%82%D8%B9_%D9%88%D9%8A%D8%A8" target="_blank" rel="noopener">الموقع الإلكتروني</a> ليس منتجاً جاهزاً بمقاس واحد. قبل الحديث عن السعر، يجب أن تعرف إلى أي فئة ينتمي مشروعك.</p>
<ul>
<li><strong>الموقع التعريفي</strong> يقدّم نشاطك: من أنت، وماذا تقدّم، وكيف يمكن التواصل معك. إنه نقطة البداية لأغلب المحلات والعيادات والمكاتب والحرفيين.</li>
<li><strong>المتجر الإلكتروني</strong> يبيع مباشرة عبر الإنترنت: كتالوج، سلة مشتريات، أداء، وتسيير الطلبات من لوحة تحكم.</li>
<li><strong>الحل حسب الطلب</strong> يذهب أبعد من ذلك: تطبيق ويب أو هاتف، نظام CRM، فضاء خاص بالعملاء، أتمتة المهام. يُبنى حول طريقة عملك.</li>
</ul>

<h2 id="ce-qui-fait-varier">ما الذي يحدد السعر</h2>
<p>قد يتشابه موقعان على الشاشة وتختلف تكلفتهما كثيراً. أهم العوامل:</p>
<ol>
<li><strong>عدد الصفحات وحجم المحتوى.</strong> ثلاث صفحات مكتوبة بعناية لا تتطلب نفس العمل الذي يتطلبه كتالوج من مئة منتج.</li>
<li><strong>الخصائص.</strong> استمارة تواصل، حجز، أداء إلكتروني، فضاء للأعضاء، تعدد اللغات: كل إضافة تتطلب تطويراً واختبارات.</li>
<li><strong>التصميم.</strong> قالب مُكيَّف أقل تكلفة من هوية بصرية مصممة حسب الطلب مع حركات ومسارات استخدام مدروسة.</li>
<li><strong>الظهور في محركات البحث.</strong> يجب أن يُبنى الموقع لـ Google منذ البداية (البنية، السرعة، المحتوى). وهذا ما يسمى <a href="https://ar.wikipedia.org/wiki/%D8%AA%D8%AD%D8%B3%D9%8A%D9%86_%D9%85%D8%AD%D8%B1%D9%83%D8%A7%D8%AA_%D8%A7%D9%84%D8%A8%D8%AD%D8%AB" target="_blank" rel="noopener">تحسين محركات البحث</a>.</li>
<li><strong>المرافقة.</strong> الاستضافة، التكوين، الدعم والصيانة بعد الإطلاق.</li>
</ol>

<h2 id="couts-caches">المصاريف الخفية التي يجب الانتباه إليها</h2>
<p>قد يُخفي عرض السعر المنخفض مصاريف تظهر لاحقاً. قبل التوقيع، تحقق دائماً من:</p>
<ul>
<li><strong>اسم النطاق والاستضافة</strong>: هل هما مشمولان، ولأي مدة؟ ومن يملكهما؟</li>
<li><strong>الصيانة</strong>: التحديثات، الأمان، النسخ الاحتياطية. الموقع غير المُتعهَّد يصبح بطيئاً وعرضة للاختراق.</li>
<li><strong>التعديلات</strong>: هل يمكنك تغيير سعر أو صورة بنفسك، أم يجب الدفع مقابل كل تدخل؟</li>
<li><strong>المحتوى</strong>: هل النصوص والصور مُقدَّمة، أم على عاتقك؟</li>
</ul>

<h2 id="nos-prix">أسعارنا في AMweb</h2>
<p>في AMweb نعرض أسعارنا بوضوح، مع <strong>تسهيلات في الأداء</strong> على جميع العروض:</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>صفحة هبوط</span><strong>{{prix:landing}} MAD</strong><small>صفحة واحدة حسب الطلب، تُسلَّم خلال 24 ساعة كحد أقصى</small></a>
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>موقع حسب الطلب</span><strong>{{prix:ecommerce}}+ MAD</strong><small>متجر إلكتروني أو وظائف حسب اختيارك، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>باقة بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>
<p>مترددون بين عرضين؟ <a href="../offres.html#finder">أداة الاختيار في أربعة أسئلة</a> تقترح عليكم العرض الأنسب، مع سعره ومدة إنجازه الحقيقية.</p>

<h2 id="bien-choisir">كيف تختار جيداً</h2>
<p>الميزانية المناسبة ليست الأقل، بل التي تجلب لك أكبر عدد من العملاء. انطلق من هدفك (أن يجدك الناس، أن تبيع، أن تؤتمت عملك)، واطلب عرض سعر مفصلاً، وقارن ما هو مشمول فعلاً. وإذا كان لديك موقع، فابدأ بـ<a href="../index.html#audit">التدقيق المجاني خلال 48 ساعة</a>: سيخبرك بما يستحق التحسين فعلاً.</p>$amw$ where slug = $amw$combien-coute-un-site-web-au-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="definitions">أداتان ومهمتان</h2>
<p><strong>الموقع التعريفي</strong> يقدّم ويطمئن. يعرض خدماتك وأعمالك ومواعيد عملك، ويدفع الزائر إلى الاتصال بك أو مراسلتك عبر واتساب أو زيارتك.</p>
<p><strong>المتجر الإلكتروني</strong> يبيع. يضيف كتالوجاً وسلة مشتريات ومرحلة أداء ولوحة تحكم لتسيير الطلبات. وهذا ما تسميه ويكيبيديا <a href="https://ar.wikipedia.org/wiki/%D8%AA%D8%AC%D8%A7%D8%B1%D8%A9_%D8%A5%D9%84%D9%83%D8%AA%D8%B1%D9%88%D9%86%D9%8A%D8%A9" target="_blank" rel="noopener">التجارة الإلكترونية</a>: تبادل السلع والخدمات عبر الإنترنت.</p>

<h2 id="quand-vitrine">متى تختار موقعاً تعريفياً</h2>
<ul>
<li>تبيع <strong>خدمة</strong> (عيادة، مكتب، وكالة، حرفي، مدرسة، مطعم).</li>
<li>تُختم مبيعاتك عبر الهاتف أو واتساب أو في المحل.</li>
<li>تريد أولاً <strong>الظهور على Google</strong> وكسب الثقة.</li>
</ul>
<p>في AMweb، يكلف <a href="../offres.html#vitrine">الموقع التعريفي</a> {{prix:vitrine}} درهم مقابل 3 صفحات حسب الطلب، يُسلَّم خلال أسبوع إلى أسبوعين.</p>

<h2 id="quand-ecommerce">متى تختار متجراً إلكترونياً</h2>
<ul>
<li>تبيع <strong>منتجات</strong> بأسعار ثابتة.</li>
<li>تتلقى أسئلة متكررة كثيرة («بكم هذا؟»، «هل ما زال المقاس M متوفراً؟»).</li>
<li>تريد البيع <strong>على مدار الساعة</strong>، حتى عندما يكون المحل مغلقاً.</li>
</ul>
<p>يبدأ <a href="../offres.html#ecommerce">الموقع حسب الطلب</a> من AMweb، مع المتجر الإلكتروني، من {{prix:ecommerce}} درهم: صفحات غير محدودة، أداء إلكتروني مدمج، لوحة تحكم وتحسين متقدم لمحركات البحث.</p>

<h2 id="hybride">الحل الوسط، المنتشر كثيراً في المغرب</h2>
<p>تبدأ كثير من المحلات المغربية بكتالوج على الإنترنت والطلب عبر واتساب، ثم تنتقل إلى الأداء الإلكتروني عندما يرتفع حجم الطلبات. إنها استراتيجية جيدة: تختبر الطلب دون بناء كل شيء من اليوم الأول. وفي جميع الحالات، يجب أن يكون موقعك مقروءاً تماماً على الهاتف: هذا هو مبدأ <a href="https://ar.wikipedia.org/wiki/%D8%AA%D8%B5%D9%85%D9%8A%D9%85_%D9%85%D8%AA%D8%AC%D8%A7%D9%88%D8%A8" target="_blank" rel="noopener">التصميم المستجيب</a>.</p>

<h2 id="methode">الطريقة في ثلاثة أسئلة</h2>
<ol>
<li>هل يستطيع عملاؤك الشراء دون التحدث إليك؟ إذا كان الجواب نعم، ففكّر في المتجر الإلكتروني.</li>
<li>هل لديك أكثر من 3 صفحات من المحتوى لعرضها؟ إذا كان الجواب نعم، فقارن بين العرضين.</li>
<li>هل تحتاج أدوات خاصة (CRM، فضاء للعملاء، تطبيق)؟ إذن اطّلع على <a href="../offres.html#premium">باقة بريميوم</a>.</li>
</ol>
<p>لتقرر بسرعة، جرّب <a href="../offres.html#finder">أداة اختيار العرض</a>: أربعة أسئلة وتوصية واضحة.</p>$amw$ where slug = $amw$site-vitrine-ou-e-commerce$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="definition">ما هو نظام CRM؟</h2>
<p>نظام CRM (Customer Relationship Management)، أي <a href="https://ar.wikipedia.org/wiki/%D8%A5%D8%AF%D8%A7%D8%B1%D8%A9_%D8%B9%D9%84%D8%A7%D9%82%D8%A7%D8%AA_%D8%A7%D9%84%D8%B9%D9%85%D9%84%D8%A7%D8%A1" target="_blank" rel="noopener">إدارة علاقات العملاء</a>، أداة تجمع في مكان واحد كل ما يتعلق بعملائك والمهتمين بخدماتك: معلومات التواصل، المحادثات، عروض الأسعار، الطلبات والمتابعات.</p>

<h2 id="signes">علامات تدل على أنك تحتاجه</h2>
<ul>
<li>تضيع منك طلبات لأنها تصل عبر قنوات كثيرة (الهاتف، واتساب، إنستغرام، الاستمارات).</li>
<li>لا تعرف عدد عروض الأسعار المعلقة، ولا أيها يحتاج إلى متابعة.</li>
<li>عدة أشخاص في الفريق يجيبون العملاء دون الاطلاع على السجل السابق.</li>
<li>تريد أرقاماً: من أين يأتي عملاؤك، وكم يدر عليك كل مصدر.</li>
</ul>

<h2 id="benefices">ما الذي يغيّره نظام CRM يومياً</h2>
<ol>
<li><strong>كل شيء في مكان واحد</strong>: لكل عميل بطاقة تضم سجله الكامل.</li>
<li><strong>لا متابعة منسية</strong>: تذكيرات تلقائية لعروض الأسعار والمواعيد.</li>
<li><strong>فريق منسجم</strong>: الجميع يرى مرحلة كل ملف.</li>
<li><strong>قرارات مبنية على الأرقام</strong>: لوحات قيادة بسيطة وواضحة.</li>
</ol>

<h2 id="marche-ou-mesure">CRM جاهز أم CRM حسب الطلب؟</h2>
<p>تناسب أنظمة CRM الجاهزة كثيراً من الشركات، لكنها تفرض منطقها الخاص، وغالباً باللغة الإنجليزية فقط، مع اشتراك عن كل مستخدم. أما نظام CRM <strong>حسب الطلب</strong> فيتكيّف مع مهنتك: مراحل البيع لديك، وثائقك، أدوار فريقك، بالفرنسية أو العربية. ويرتبط مباشرة بموقعك الإلكتروني (كل استمارة تنشئ بطاقة عميل) وبالأدوات التي تستعملها حالياً.</p>

<h2 id="connecter">اربطه بموقعك وبواتساب</h2>
<p>تظهر القوة الحقيقية عندما يرتبط نظام CRM بقنواتك: طلب على موقعك ينشئ بطاقة تلقائياً، وتُرسَل رسالة تأكيد، وتُبرمَج المتابعة. النتيجة: إدخال أقل للبيانات، وتجاوب أسرع.</p>

<h2 id="prix">كم يكلف؟</h2>
<p>في AMweb، تندرج أنظمة CRM والتطبيقات حسب الطلب ضمن <a href="../offres.html#premium">باقة بريميوم</a>، ابتداءً من {{prix:premium}} درهم. ويُحدَّد السعر النهائي معاً خلال موعد، حسب احتياجاتك، مع تسهيلات في الأداء. اكتشف أيضاً خبرتنا في <a href="../index.html#services">التطبيقات وأنظمة CRM</a>.</p>$amw$, faq = $amw$[["ما هو نظام CRM؟", "نظام CRM (إدارة علاقات العملاء) أداة تجمع المعلومات المتعلقة بعملائك والمهتمين بخدماتك: معلومات التواصل، المحادثات، عروض الأسعار، الطلبات والمتابعات."], ["كم يكلف نظام CRM حسب الطلب في المغرب؟", "في AMweb، تندرج أنظمة CRM حسب الطلب ضمن باقة بريميوم، ابتداءً من {{prix:premium}} درهم. ويُحدَّد السعر النهائي خلال موعد حسب احتياجاتك."]]$amw$::jsonb where slug = $amw$crm-pme-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="produits">ابدأ بمنتجاتك</h2>
<p>أفضل المتاجر تبدأ بعرض واضح: بضعة منتجات رئيسية معروضة بعناية أفضل من كتالوج ضخم بأوصاف رديئة. يجب أن تتضمن كل صفحة منتج صوراً حقيقية وسعراً ووصفاً دقيقاً وآجال التوصيل.</p>

<h2 id="paiement">وسائل الأداء</h2>
<ul>
<li><strong>الأداء بالبطاقة البنكية</strong>: في المغرب، يمر عبر حل أداء مرتبط بـ <a href="https://www.cmi.co.ma/" target="_blank" rel="noopener">مركز CMI</a> أو عبر مزود معتمد، من خلال بنكك.</li>
<li><strong>الدفع عند الاستلام</strong>: منتشر جداً في المغرب، ويطمئن العملاء الذين يطلبون لأول مرة.</li>
<li><strong>التحويل البنكي</strong>: مفيد للطلبات الكبيرة أو للعملاء المهنيين.</li>
</ul>
<p>اقتراح عدة خيارات يقلل من التخلي عن سلة المشتريات. <a href="../offres.html#ecommerce">المتجر الإلكتروني من AMweb</a> يدمج الأداء الإلكتروني ويتكيّف مع هذه الوسائل.</p>

<h2 id="livraison">التوصيل</h2>
<p>اختر شريك توصيل موثوقاً يغطي مدن عملائك، واعرض المصاريف والآجال بوضوح، وأرسل رسالة تتبع. التوصيل الجيد يحوّل الشراء الأول إلى عميل وفيّ.</p>

<h2 id="regles">القواعد الواجب معرفتها</h2>
<ul>
<li><strong>حماية المستهلك</strong>: يؤطر القانون 31.08 البيع عن بعد، خاصة إعلام العميل وحق التراجع.</li>
<li><strong>المعطيات الشخصية</strong>: يفرض القانون 09.08 حماية معطيات عملائك وإخبارهم بكيفية استعمالها. و<a href="https://www.cndp.ma/" target="_blank" rel="noopener">اللجنة الوطنية لمراقبة حماية المعطيات ذات الطابع الشخصي (CNDP)</a> هي السلطة المختصة.</li>
<li><strong>الصفحات الإلزامية</strong>: الإشعارات القانونية، الشروط العامة للبيع، سياسة الخصوصية.</li>
</ul>
<p>اعرض شروطك العامة على مهني في القانون لمراجعتها: هذا الدليل لا يعوّض استشارة قانونية.</p>

<h2 id="confiance">ما الذي يطمئن قبل الشراء</h2>
<ol>
<li>موقع سريع ومثالي على الهاتف؛</li>
<li>آراء عملاء ظاهرة؛</li>
<li>رقم واتساب لطرح الأسئلة؛</li>
<li>شروط إرجاع واضحة؛</li>
<li>موقع مؤمَّن بـ HTTPS.</li>
</ol>

<h2 id="lancer">مستعد للانطلاق؟</h2>
<p><a href="https://ar.wikipedia.org/wiki/%D8%AA%D8%AC%D8%A7%D8%B1%D8%A9_%D8%A5%D9%84%D9%83%D8%AA%D8%B1%D9%88%D9%86%D9%8A%D8%A9" target="_blank" rel="noopener">التجارة الإلكترونية</a> تكافئ من يبدأ بشكل جيد. <a href="../offres.html#ecommerce">موقعنا حسب الطلب ابتداءً من {{prix:ecommerce}} درهم</a> يشمل متجراً متكاملاً، أداءً إلكترونياً مدمجاً، لوحة تحكم، تحسيناً متقدماً لمحركات البحث ودعماً ذا أولوية، مع تسهيلات في الأداء. اقرأ أيضاً مقارنتنا <a href="site-vitrine-ou-e-commerce.html">موقع تعريفي أم متجر إلكتروني</a>.</p>$amw$ where slug = $amw$vendre-en-ligne-au-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set description = $amw$Combien coûte une boutique en ligne au Maroc en 2026 ? Ce qui fait le prix, les frais à prévoir après le lancement et notre Site sur mesure dès {{prix:ecommerce}} MAD.$amw$, corps = $amw$<h2 id="ce-qui-est-inclus">Ce qu'un site e-commerce doit contenir</h2>
<p>Un vrai site de <a href="https://fr.wikipedia.org/wiki/Commerce_en_ligne" target="_blank" rel="noopener">commerce en ligne</a> ne se limite pas à des photos de produits. Pour vendre sans vous faire perdre de temps, il doit au minimum proposer :</p>
<ul>
<li><strong>un catalogue</strong> avec catégories, filtres, variantes (taille, couleur) et stocks ;</li>
<li><strong>un panier et une commande</strong> simples sur téléphone, sans création de compte obligatoire ;</li>
<li><strong>les modes de paiement</strong> utilisés au Maroc : paiement à la livraison, et paiement par carte si vous le souhaitez ;</li>
<li><strong>un tableau de bord</strong> pour suivre les commandes, changer un prix ou ajouter un produit vous-même ;</li>
<li><strong>les pages obligatoires</strong> : conditions de vente, livraison et retours, confidentialité.</li>
</ul>

<h2 id="ce-qui-fait-varier">Ce qui fait varier le prix</h2>
<ol>
<li><strong>Le nombre de produits et leur complexité.</strong> Dix produits sans variantes ne demandent pas le même travail que cinq cents références avec tailles et couleurs. L'import depuis un fichier Excel fait gagner beaucoup de temps.</li>
<li><strong>Le paiement par carte.</strong> Il demande un contrat avec votre banque et le CMI, puis l'intégration et les tests du module. Notre guide sur le <a href="paiement-en-ligne-site-maroc.html">paiement en ligne au Maroc</a> détaille les démarches.</li>
<li><strong>La livraison.</strong> Frais par ville ou par quartier, retrait en magasin, liaison avec une société de livraison : chaque règle s'ajoute au paramétrage.</li>
<li><strong>Les langues.</strong> Un site en français et en arabe demande une mise en page de droite à gauche et des fiches traduites.</li>
<li><strong>Le design.</strong> Une boutique sur mesure, à vos couleurs, coûte plus qu'un modèle à peine modifié, mais elle inspire davantage confiance.</li>
</ol>

<h2 id="frais-apres">Les frais à prévoir après le lancement</h2>
<p>Le prix du site n'est qu'une partie du budget. Avant de vous lancer, comptez aussi :</p>
<ul>
<li><strong>le renouvellement</strong> du domaine et de l'hébergement après la première année ;</li>
<li><strong>les commissions bancaires</strong> sur les paiements par carte, négociées avec votre banque ;</li>
<li><strong>la livraison</strong> et les retours, surtout en paiement à la livraison ;</li>
<li><strong>les photos</strong> de vos produits, qui font une grande partie des ventes ;</li>
<li><strong>la publicité</strong> (Instagram, TikTok, Google) pendant les premiers mois, le temps que le référencement prenne le relais.</li>
</ul>

<h2 id="nos-prix">Nos prix</h2>
<p>Chez AMweb, le <strong>Site sur mesure</strong>, boutique en ligne incluse, démarre à <strong>{{prix:ecommerce}} MAD</strong>, avec catalogue, panier, paiement intégré, tableau de bord et SEO avancé. Le même prix s'applique à Kénitra, Rabat, Salé et partout au Maroc, avec des facilités de paiement.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 page sur mesure, livrée en 24 h maximum</small></a>
  <a href="../offres.html#vitrine"><span>Site Vitrine</span><strong>{{prix:vitrine}} MAD</strong><small>3 pages sur mesure, SEO de base, hébergement 1 an inclus</small></a>
  <a href="../offres.html#ecommerce"><span>Site sur mesure</span><strong>dès {{prix:ecommerce}} MAD</strong><small>Boutique en ligne ou fonctionnalités au choix, paiement intégré, tableau de bord</small></a>
  <a href="../offres.html#premium"><span>Pack Premium</span><strong>dès {{prix:premium}} MAD</strong><small>Application, CRM, SEO avancé, prix défini en rendez-vous</small></a>
</div>
<p>Vous avez une activité précise ? Voyez nos pages pour les <a href="../creation-site-web-boutique-vetements.html">boutiques de vêtements</a>, les <a href="../creation-site-web-parapharmacie.html">parapharmacies</a> ou les <a href="../creation-site-web-animalerie.html">animaleries</a>.</p>

<h2 id="comparer">Comment comparer deux devis</h2>
<p>Mettez les devis côte à côte et vérifiez, ligne par ligne : le nombre de produits intégrés, les modes de paiement, la formation au tableau de bord, la durée d'hébergement incluse, le prix de la deuxième année et la propriété du nom de domaine. Le moins cher au départ devient souvent le plus cher si chaque modification se paie à part.</p>$amw$, faq = $amw$[["Combien coûte un site e-commerce au Maroc ?", "Chez AMweb, le Site sur mesure démarre à {{prix:ecommerce}} MAD, avec catalogue, panier, paiement intégré et tableau de bord. Les devis du marché varient beaucoup selon le nombre de produits, les modes de paiement et le design."], ["Peut-on lancer une boutique avec le paiement à la livraison seulement ?", "Oui, c'est même le mode le plus utilisé au Maroc. Le paiement par carte peut être ajouté plus tard, une fois le contrat signé avec votre banque."], ["Combien de temps faut-il pour créer une boutique en ligne ?", "Comptez en général quelques semaines, selon le nombre de produits et la rapidité de réception des photos et des textes."]]$amw$::jsonb where slug = $amw$prix-site-e-commerce-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="comment-on-cherche">Comment les clients cherchent un restaurant</h2>
<p>Les recherches sont courtes et souvent faites juste avant le repas : « tacos Kénitra », « restaurant familial Kénitra », « restaurant ouvert maintenant ». Google répond avec une carte et quelques adresses. Celles qui apparaissent sont celles dont il comprend le mieux le menu, les horaires et l'emplacement, et qui ont de bons avis.</p>
<p>Votre site et votre <a href="apparaitre-sur-google-maps-kenitra.html">fiche Google Maps</a> travaillent donc ensemble : la fiche attire le regard, le site convainc et donne envie de réserver ou de commander.</p>

<h2 id="checklist">La check-list d'un bon site de restaurant</h2>
<ol>
<li><strong>Un menu en texte, pas en PDF.</strong> Plats, prix, photos. Un PDF se lit mal sur téléphone et Google le comprend mal.</li>
<li><strong>Les horaires à jour</strong>, y compris pendant le Ramadan et les jours fériés, identiques sur le site et sur Google.</li>
<li><strong>Un bouton pour appeler</strong> et un bouton WhatsApp, visibles dès l'ouverture de la page.</li>
<li><strong>La réservation</strong> : un formulaire simple, ou un message WhatsApp déjà rédigé.</li>
<li><strong>La livraison et la vente à emporter</strong> : vos zones, ou des liens vers vos plateformes.</li>
<li><strong>L'adresse avec une carte</strong>, le quartier (Maamora, Bir Rami, centre-ville...) et le parking.</li>
<li><strong>De vraies photos</strong> de vos plats et de votre salle.</li>
<li><strong>Un menu QR code</strong> en salle, qui ouvre la même carte toujours à jour. Voir notre article sur le <a href="menu-qr-code-restaurant-maroc.html">menu QR code</a>.</li>
</ol>

<h2 id="erreurs">Les erreurs qui font perdre des clients</h2>
<ul>
<li>Un site lent, qui met plusieurs secondes à s'afficher en 4G.</li>
<li>Des prix qui ne correspondent plus à la carte réelle.</li>
<li>Un numéro de téléphone qui ne répond pas ou un compte WhatsApp jamais consulté.</li>
<li>Des horaires différents entre le site, Google et Instagram.</li>
</ul>

<h2 id="kenitra">Ce qui compte en plus à Kénitra</h2>
<p>Kénitra compte beaucoup d'étudiants, de familles et de salariés des zones industrielles, et l'été attire du monde vers Mehdia. Selon votre clientèle, mettez en avant les formules étudiantes, le coin famille, les menus du midi pour les entreprises ou les horaires d'été. Un site qui parle à votre clientèle réelle convertit mieux qu'un site générique.</p>

<h2 id="budget">Quel budget ?</h2>
<p>Pour la plupart des restaurants, un <strong>Site Vitrine</strong> à <strong>{{prix:vitrine}} MAD</strong> suffit : menu, réservation, horaires et référencement local. Si vous voulez prendre vos commandes en ligne sans commission par commande, le <strong>Site sur mesure</strong> dès <strong>{{prix:ecommerce}} MAD</strong> est la suite logique. Tous les détails sont sur notre page <a href="../creation-site-web-restaurant.html">création de site web pour restaurant</a>.</p>$amw$ where slug = $amw$site-restaurant-kenitra$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="definition">Ce qu'est un site vitrine</h2>
<p>Un site vitrine présente votre activité et vous apporte des demandes : qui vous êtes, ce que vous proposez, pourquoi vous choisir et comment vous joindre. Il ne vend pas directement en ligne, à la différence d'un <a href="prix-site-e-commerce-maroc.html">site e-commerce</a>. Pour la plupart des cabinets et des sociétés de services de la capitale, c'est le bon point de départ.</p>

<h2 id="inclus">Ce qui doit être inclus dans le prix</h2>
<ul>
<li><strong>Un design sur mesure</strong>, à vos couleurs, pensé d'abord pour le téléphone.</li>
<li><strong>Les pages essentielles</strong> : accueil, services, à propos, contact. Une page par service aide beaucoup le référencement.</li>
<li><strong>Le référencement de base</strong> : titres, descriptions, structure claire, plan du site envoyé à Google.</li>
<li><strong>Les moyens de contact</strong> : formulaire, WhatsApp, téléphone cliquable, carte.</li>
<li><strong>L'hébergement et le HTTPS</strong> pour la première année au moins.</li>
<li><strong>Les pages légales</strong> : mentions légales et confidentialité conforme à la loi 09-08.</li>
</ul>

<h2 id="ce-qui-fait-monter">Ce qui fait monter le prix à Rabat</h2>
<ol>
<li><strong>Le bilinguisme.</strong> Beaucoup d'entreprises de Rabat s'adressent à un public francophone et arabophone, parfois anglophone. Chaque langue ajoutée demande une mise en page et des textes adaptés.</li>
<li><strong>Le nombre de pages.</strong> Un cabinet qui présente dix domaines d'intervention a besoin de dix pages, pas de trois.</li>
<li><strong>Les fonctions en plus</strong> : prise de rendez-vous, espace client, catalogue de réalisations, blog.</li>
<li><strong>La rédaction.</strong> Des textes écrits pour vos clients et pour Google, plutôt que copiés d'ailleurs, demandent du temps mais font la différence.</li>
</ol>

<h2 id="nos-prix">Nos prix pour les entreprises de Rabat</h2>
<p>Basés à Kénitra, à moins d'une heure de Rabat, nous appliquons les mêmes prix dans toute la région. Le <strong>Site Vitrine</strong> est à <strong>{{prix:vitrine}} MAD</strong> : 3 pages sur mesure, SEO de base et hébergement un an inclus, avec des facilités de paiement.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 page sur mesure, livrée en 24 h maximum</small></a>
  <a href="../offres.html#vitrine"><span>Site Vitrine</span><strong>{{prix:vitrine}} MAD</strong><small>3 pages sur mesure, SEO de base, hébergement 1 an inclus</small></a>
  <a href="../offres.html#ecommerce"><span>Site sur mesure</span><strong>dès {{prix:ecommerce}} MAD</strong><small>Boutique en ligne ou fonctionnalités au choix, paiement intégré, tableau de bord</small></a>
  <a href="../offres.html#premium"><span>Pack Premium</span><strong>dès {{prix:premium}} MAD</strong><small>Application, CRM, SEO avancé, prix défini en rendez-vous</small></a>
</div>
<p>On travaille avec vous en visio, au téléphone ou en rendez-vous. Pour en savoir plus sur notre façon de travailler dans la capitale, voyez notre page <a href="../creation-site-web-rabat.html">création de site web à Rabat</a>.</p>

<h2 id="eviter">Comment éviter de payer deux fois</h2>
<p>Demandez toujours, par écrit : à qui appartient le nom de domaine, ce que coûte la deuxième année, si vous pourrez modifier vous-même vos textes, et ce qui est prévu pour le référencement. Un site vitrine pas cher mais impossible à faire évoluer finit souvent par être refait entièrement.</p>$amw$ where slug = $amw$prix-site-vitrine-rabat$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="trois-types">Les trois types d'applications</h2>
<ul>
<li><strong>L'application web</strong> s'ouvre dans le navigateur, sur téléphone comme sur ordinateur. Pas de téléchargement, pas de store, une seule version à maintenir. Idéale pour un espace client, un outil de gestion ou une prise de commande.</li>
<li><strong>L'application installable</strong> (appelée PWA) est une application web qui s'ajoute à l'écran d'accueil et peut fonctionner en partie hors connexion. Elle ressemble à une application classique, sans passer par les stores.</li>
<li><strong>L'application native</strong>, publiée sur l'App Store et Google Play, accède à toutes les fonctions du téléphone. Elle demande plus de développement, de tests et de suivi.</li>
</ul>

<h2 id="ce-qui-fait-le-prix">Ce qui fait le prix</h2>
<ol>
<li><strong>Le nombre d'écrans et de parcours.</strong> Une application avec trois écrans et une avec trente n'ont rien à voir.</li>
<li><strong>Les comptes utilisateurs</strong> : connexion, rôles (client, employé, administrateur), mot de passe oublié.</li>
<li><strong>Les paiements</strong> et les abonnements.</li>
<li><strong>Les liaisons avec d'autres outils</strong> : site, CRM, comptabilité, WhatsApp, SMS.</li>
<li><strong>Le tableau de bord</strong> pour gérer les données sans passer par un développeur.</li>
<li><strong>La publication sur les stores</strong> et les mises à jour régulières, pour une application native.</li>
</ol>

<h2 id="stores">Les frais des stores</h2>
<p>Publier une application native implique aussi des comptes développeur : Google Play demande des frais d'inscription uniques, et Apple un abonnement annuel au programme développeur. Les stores prélèvent en plus une commission sur certains achats faits dans l'application. Une application web ou installable évite ces frais.</p>

<h2 id="demarrer">Comment démarrer sans trop dépenser</h2>
<p>Commencez par la version la plus simple qui résout votre problème principal : souvent une application web avec les deux ou trois fonctions qui vous font gagner du temps chaque jour. Utilisez-la quelques semaines avec vos clients ou votre équipe, puis ajoutez ce qui manque vraiment. C'est la même logique que pour un <a href="crm-pme-maroc.html">CRM sur mesure</a>.</p>

<h2 id="nos-prix">Nos prix</h2>
<p>Les applications et les CRM sur mesure font partie de notre <strong>Pack Premium</strong>, à partir de <strong>{{prix:premium}} MAD</strong>. Le prix exact se définit en rendez-vous, après avoir listé ensemble les écrans et les fonctions.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 page sur mesure, livrée en 24 h maximum</small></a>
  <a href="../offres.html#vitrine"><span>Site Vitrine</span><strong>{{prix:vitrine}} MAD</strong><small>3 pages sur mesure, SEO de base, hébergement 1 an inclus</small></a>
  <a href="../offres.html#ecommerce"><span>Site sur mesure</span><strong>dès {{prix:ecommerce}} MAD</strong><small>Boutique en ligne ou fonctionnalités au choix, paiement intégré, tableau de bord</small></a>
  <a href="../offres.html#premium"><span>Pack Premium</span><strong>dès {{prix:premium}} MAD</strong><small>Application, CRM, SEO avancé, prix défini en rendez-vous</small></a>
</div>$amw$, faq = $amw$[["Une application web peut-elle remplacer une application mobile ?", "Dans beaucoup de cas, oui : espace client, prise de commande, suivi de dossiers, outils internes. Elle s'ouvre sur tous les téléphones sans téléchargement. Une application native se justifie surtout si vous avez besoin de fonctions avancées du téléphone."], ["Combien coûte une application chez AMweb ?", "Les applications relèvent du Pack Premium, à partir de {{prix:premium}} MAD. Le prix exact dépend des écrans et des fonctions, et se fixe en rendez-vous."]]$amw$::jsonb where slug = $amw$prix-application-mobile-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="ce-que-c-est">Ce que recouvre le SEO</h2>
<p>Le <a href="https://fr.wikipedia.org/wiki/Optimisation_pour_les_moteurs_de_recherche" target="_blank" rel="noopener">référencement naturel</a> regroupe tout ce qui aide votre site à apparaître dans les résultats gratuits de Google. Pour une entreprise marocaine, il comprend quatre grands chantiers :</p>
<ol>
<li><strong>La technique</strong> : vitesse, affichage mobile, HTTPS, plan du site, pages bien indexées dans Google Search Console et Bing.</li>
<li><strong>Le contenu</strong> : une page par service, par ville ou par métier, des articles qui répondent aux questions de vos clients.</li>
<li><strong>Le local</strong> : la fiche Google Business Profile, les avis, les mêmes coordonnées partout, les annuaires marocains.</li>
<li><strong>La notoriété</strong> : des liens et des mentions depuis d'autres sites sérieux.</li>
</ol>

<h2 id="facturation">Comment se facture le SEO</h2>
<ul>
<li><strong>Le SEO de départ</strong>, inclus à la création du site : structure, titres, descriptions, vitesse, envoi à Google. C'est la base, et elle devrait toujours être incluse.</li>
<li><strong>La prestation ponctuelle</strong> : un audit et une série de corrections, une fiche Google optimisée, un lot de pages ou d'articles.</li>
<li><strong>Le suivi mensuel</strong> : contenus réguliers, suivi des positions, gestion des avis, ajustements. Les résultats du SEO se construisent sur plusieurs mois.</li>
</ul>

<h2 id="a-fuir">Les promesses à fuir</h2>
<ul>
<li><strong>« Première place garantie sur Google. »</strong> Personne ne contrôle le classement de Google : c'est une promesse impossible à tenir.</li>
<li><strong>« Des centaines de liens en une semaine. »</strong> Ces liens achetés en masse peuvent faire chuter votre site.</li>
<li><strong>Des textes cachés ou bourrés de mots-clés.</strong> Google le détecte et le sanctionne.</li>
<li><strong>Aucun rapport.</strong> Une prestation sérieuse vous montre ce qui a été fait, et les résultats dans Search Console.</li>
</ul>

<h2 id="mesurer">Comment mesurer les résultats</h2>
<p>Demandez l'accès à Google Search Console et à Google Analytics, à votre nom. Vous y verrez les recherches qui vous amènent des visiteurs, votre position moyenne et le nombre de demandes reçues. Le bon indicateur n'est pas une position isolée, mais le nombre de clients venus de Google.</p>

<h2 id="chez-amweb">Chez AMweb</h2>
<p>Le SEO de base est inclus dans le <strong>Site Vitrine</strong> à <strong>{{prix:vitrine}} MAD</strong>, et le SEO avancé dans le <strong>Site sur mesure</strong> et le <strong>Pack Premium</strong>. Pour un site existant, commencez par notre <a href="../index.html#audit">audit gratuit en 48 h</a> : il montre ce qui vous fait perdre des visiteurs, avant toute dépense.</p>$amw$, faq = $amw$[["Le SEO est-il inclus dans la création d'un site ?", "Le SEO de base devrait toujours l'être : structure, titres, descriptions, vitesse et envoi à Google. Chez AMweb, il est inclus dans toutes les formules, et le SEO avancé dans le Site sur mesure et le Pack Premium."], ["En combien de temps voit-on les résultats du SEO ?", "Les premiers effets apparaissent souvent après quelques semaines, et les résultats solides se construisent sur plusieurs mois, selon la concurrence et la qualité du contenu."]]$amw$::jsonb where slug = $amw$prix-referencement-seo-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="deux-modes">Les deux grands modes de paiement</h2>
<ul>
<li><strong>Le paiement à la livraison</strong> reste très répandu : le client paie le livreur à la réception. Il rassure les acheteurs qui découvrent votre boutique, mais il expose aux refus à la porte.</li>
<li><strong>Le paiement par carte</strong> encaisse la commande immédiatement. Il est indispensable pour les clients à l'étranger et pratique pour les acomptes (réservations, gâteaux sur commande, location).</li>
</ul>
<p>La plupart des boutiques marocaines proposent les deux, en laissant le client choisir.</p>

<h2 id="cmi">Le rôle du CMI</h2>
<p>Au Maroc, l'acceptation des cartes bancaires sur internet passe par le <a href="https://www.cmi.co.ma/" target="_blank" rel="noopener">Centre Monétique Interbancaire (CMI)</a>, en lien avec votre banque. Concrètement, votre site redirige le client vers une page de paiement sécurisée, puis reçoit la confirmation de la transaction. Votre site ne voit jamais le numéro de carte complet.</p>

<h2 id="demarches">Les démarches à prévoir</h2>
<ol>
<li><strong>Une entreprise enregistrée</strong> et un compte bancaire professionnel à son nom.</li>
<li><strong>Une demande auprès de votre banque</strong> pour un contrat d'acceptation des paiements en ligne. Les documents et les délais varient selon les banques : renseignez-vous tôt.</li>
<li><strong>Un site conforme</strong> : HTTPS, conditions générales de vente, politique de livraison et de retour, mentions légales et confidentialité.</li>
<li><strong>L'intégration et les tests</strong> du module de paiement sur votre site, avant l'ouverture au public.</li>
</ol>
<p>Les commissions sur chaque paiement se négocient avec votre banque : intégrez-les dans vos prix.</p>

<h2 id="livraison">Réussir le paiement à la livraison</h2>
<ul>
<li>Confirmez chaque commande par téléphone ou WhatsApp avant l'envoi.</li>
<li>Affichez clairement les frais et délais de livraison avant la commande.</li>
<li>Suivez les refus par client : au-delà d'un certain nombre, demandez un acompte.</li>
</ul>
<p>Nos conseils pour <a href="vendre-en-ligne-au-maroc.html">vendre en ligne au Maroc</a> détaillent aussi la livraison et le cadre légal.</p>

<h2 id="notre-conseil">Notre conseil</h2>
<p>Lancez votre boutique avec le paiement à la livraison pendant que la demande à votre banque avance, puis ajoutez la carte. Notre <strong>Site sur mesure</strong> dès <strong>{{prix:ecommerce}} MAD</strong> est prêt pour les deux modes. Voir aussi le <a href="prix-site-e-commerce-maroc.html">prix d'un site e-commerce au Maroc</a>.</p>$amw$ where slug = $amw$paiement-en-ligne-site-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="instagram">Ce qu'Instagram fait très bien</h2>
<ul>
<li><strong>Faire découvrir</strong> vos produits grâce aux photos, aux vidéos et aux comptes qui les partagent.</li>
<li><strong>Créer un lien</strong> avec vos clients : stories, messages, nouveautés.</li>
<li><strong>Démarrer sans budget</strong> : ouvrir un compte est gratuit.</li>
</ul>

<h2 id="limites">Ses limites</h2>
<ul>
<li><strong>Vous ne contrôlez pas la vitrine.</strong> Les règles de la plateforme changent, la visibilité de vos publications aussi, et un compte peut être restreint ou piraté.</li>
<li><strong>Chaque vente demande des messages.</strong> « Prix ? », « dispo ? », « livraison à Rabat ? » : répondre prend des heures, et beaucoup de clients abandonnent.</li>
<li><strong>Peu de visibilité sur Google.</strong> Quelqu'un qui cherche « robe de soirée Kénitra » ou « croquettes livraison Salé » trouve rarement votre compte.</li>
</ul>

<h2 id="site">Ce que le site web apporte</h2>
<ul>
<li><strong>Il vous appartient</strong> : votre nom de domaine, vos pages, vos données clients.</li>
<li><strong>Il répond seul</strong> aux questions : prix, tailles, stock, livraison, paiement.</li>
<li><strong>Il prend les commandes</strong> jour et nuit, avec le paiement à la livraison ou par carte.</li>
<li><strong>Il apparaît sur Google</strong>, là où les clients cherchent avec une intention d'achat.</li>
</ul>

<h2 id="ensemble">La bonne stratégie : les deux ensemble</h2>
<ol>
<li>Instagram et TikTok attirent l'attention avec vos meilleures photos et vidéos.</li>
<li>Le lien en bio et chaque publication renvoient vers la fiche produit sur votre site.</li>
<li>Le site conclut la vente, sans dix messages.</li>
<li>Google vous amène en plus des clients qui ne vous connaissaient pas.</li>
</ol>

<h2 id="par-ou-commencer">Par où commencer</h2>
<p>Si vous vendez déjà bien sur Instagram, un <strong>Site sur mesure</strong> dès <strong>{{prix:ecommerce}} MAD</strong> vous fera gagner du temps dès le premier mois. Si vous voulez surtout être trouvé et contacté, un <strong>Site Vitrine</strong> à <strong>{{prix:vitrine}} MAD</strong> suffit. Voir aussi notre page pour les <a href="../creation-site-web-boutique-vetements.html">boutiques de vêtements</a> et notre comparatif <a href="site-vitrine-ou-e-commerce.html">site vitrine ou e-commerce</a>.</p>$amw$ where slug = $amw$site-web-ou-instagram-maroc$amw$ and lang = $amw$fr$amw$;
update public.articles set description = $amw$How much does an online store cost in Morocco in 2026? What drives the price, the costs to plan after launch, and our Custom Website from {{prix:ecommerce}} MAD.$amw$, corps = $amw$<h2 id="ce-qui-est-inclus">What an e-commerce website must include</h2>
<p>A real <a href="https://en.wikipedia.org/wiki/E-commerce" target="_blank" rel="noopener">e-commerce</a> website is more than product photos. To sell without wasting your time, it must offer at least:</p>
<ul>
<li><strong>a catalog</strong> with categories, filters, variants (size, color) and stock;</li>
<li><strong>a cart and checkout</strong> that are simple on a phone, with no mandatory account creation;</li>
<li><strong>the payment methods</strong> used in Morocco: cash on delivery, and card payment if you want it;</li>
<li><strong>a dashboard</strong> to follow orders, change a price or add a product yourself;</li>
<li><strong>the required pages</strong>: terms of sale, delivery and returns, privacy.</li>
</ul>

<h2 id="ce-qui-fait-varier">What changes the price</h2>
<ol>
<li><strong>The number of products and their complexity.</strong> Ten products without variants do not take the same work as five hundred items with sizes and colors. Importing from an Excel file saves a lot of time.</li>
<li><strong>Card payment.</strong> It requires a contract with your bank and the CMI, then integrating and testing the module. Our guide to <a href="paiement-en-ligne-site-maroc.html">online payment in Morocco</a> explains the steps.</li>
<li><strong>Delivery.</strong> Fees by city or neighborhood, in-store pickup, connection with a delivery company: each rule adds to the setup.</li>
<li><strong>Languages.</strong> A site in French and Arabic needs a right-to-left layout and translated product pages.</li>
<li><strong>Design.</strong> A custom store in your colors costs more than a barely modified template, but it builds more trust.</li>
</ol>

<h2 id="frais-apres">Costs to plan after launch</h2>
<p>The price of the website is only part of the budget. Before you start, also plan for:</p>
<ul>
<li><strong>renewing</strong> the domain and hosting after the first year;</li>
<li><strong>bank fees</strong> on card payments, negotiated with your bank;</li>
<li><strong>delivery</strong> and returns, especially with cash on delivery;</li>
<li><strong>photos</strong> of your products, which drive a large share of sales;</li>
<li><strong>advertising</strong> (Instagram, TikTok, Google) in the first months, until search engine optimization takes over.</li>
</ul>

<h2 id="nos-prix">Our prices</h2>
<p>At AMweb, the <strong>Custom Website</strong>, online store included, starts at <strong>{{prix:ecommerce}} MAD</strong>, with catalog, cart, integrated payment, dashboard and advanced SEO. The same price applies in Kénitra, Rabat, Salé and everywhere in Morocco, with payment in installments.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 custom page, delivered within 24 hours</small></a>
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>Custom Website</span><strong>from {{prix:ecommerce}} MAD</strong><small>Online store or features of your choice, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Pack</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>
<p>Do you run a specific type of business? See our pages (in French) for <a href="../../creation-site-web-boutique-vetements.html">clothing stores</a>, <a href="../../creation-site-web-parapharmacie.html">parapharmacies</a> and <a href="../../creation-site-web-animalerie.html">pet stores</a>.</p>

<h2 id="comparer">How to compare two quotes</h2>
<p>Put the quotes side by side and check, line by line: the number of products included, the payment methods, training on the dashboard, the hosting period included, the price of the second year and who owns the domain name. The cheapest offer at the start often becomes the most expensive if every change is billed separately.</p>$amw$, faq = $amw$[["How much does an e-commerce website cost in Morocco?", "At AMweb, the Custom Website starts at {{prix:ecommerce}} MAD, with catalog, cart, integrated payment and dashboard. Quotes on the market vary a lot depending on the number of products, the payment methods and the design."], ["Can you launch a store with cash on delivery only?", "Yes, it is actually the most used payment method in Morocco. Card payment can be added later, once the contract with your bank is signed."], ["How long does it take to build an online store?", "Usually a few weeks, depending on the number of products and how quickly the photos and texts are received."]]$amw$::jsonb where slug = $amw$prix-site-e-commerce-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="comment-on-cherche">How customers look for a restaurant</h2>
<p>Searches are short and often made just before the meal: "tacos Kénitra", "family restaurant Kénitra", "restaurant open now". Google answers with a map and a few addresses. The ones that appear are those whose menu, hours and location Google understands best, and that have good reviews.</p>
<p>Your website and your <a href="apparaitre-sur-google-maps-kenitra.html">Google Maps listing</a> therefore work together: the listing catches the eye, the website convinces and makes people want to book or order.</p>

<h2 id="checklist">The checklist for a good restaurant website</h2>
<ol>
<li><strong>A menu in text, not PDF.</strong> Dishes, prices, photos. A PDF is hard to read on a phone and Google understands it poorly.</li>
<li><strong>Up-to-date hours</strong>, including during Ramadan and public holidays, identical on the website and on Google.</li>
<li><strong>A call button</strong> and a WhatsApp button, visible as soon as the page opens.</li>
<li><strong>Booking</strong>: a simple form, or a pre-written WhatsApp message.</li>
<li><strong>Delivery and takeaway</strong>: your areas, or links to your platforms.</li>
<li><strong>The address with a map</strong>, the neighborhood (Maamora, Bir Rami, city center...) and parking.</li>
<li><strong>Real photos</strong> of your dishes and your dining room.</li>
<li><strong>A QR code menu</strong> at the tables, which opens the same always up-to-date menu. See our article on the <a href="menu-qr-code-restaurant-maroc.html">QR code menu</a>.</li>
</ol>

<h2 id="erreurs">Mistakes that lose customers</h2>
<ul>
<li>A slow website that takes several seconds to load on 4G.</li>
<li>Prices that no longer match the real menu.</li>
<li>A phone number nobody answers or a WhatsApp account nobody checks.</li>
<li>Different hours on the website, on Google and on Instagram.</li>
</ul>

<h2 id="kenitra">What matters even more in Kénitra</h2>
<p>Kénitra has many students, families and employees from the industrial zones, and summer brings crowds to Mehdia. Depending on your customers, highlight student deals, the family area, lunch menus for companies or summer hours. A website that speaks to your real customers converts better than a generic one.</p>

<h2 id="budget">What budget?</h2>
<p>For most restaurants, a <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong> is enough: menu, booking, hours and local SEO. If you want to take orders online without a commission on each order, the <strong>Custom Website</strong> from <strong>{{prix:ecommerce}} MAD</strong> is the logical next step. All the details are on our page (in French) about <a href="../../creation-site-web-restaurant.html">restaurant website design</a>.</p>$amw$ where slug = $amw$site-restaurant-kenitra$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="definition">What a showcase website is</h2>
<p>A showcase website presents your business and brings you inquiries: who you are, what you offer, why choose you and how to reach you. Unlike an <a href="prix-site-e-commerce-maroc.html">e-commerce website</a>, it does not sell online directly. For most firms and service companies in the capital, it is the right starting point.</p>

<h2 id="inclus">What the price should include</h2>
<ul>
<li><strong>A custom design</strong> in your colors, designed for phones first.</li>
<li><strong>The essential pages</strong>: home, services, about, contact. One page per service helps SEO a lot.</li>
<li><strong>Basic SEO</strong>: titles, descriptions, clear structure, sitemap sent to Google.</li>
<li><strong>Ways to contact you</strong>: form, WhatsApp, clickable phone number, map.</li>
<li><strong>Hosting and HTTPS</strong> for at least the first year.</li>
<li><strong>The legal pages</strong>: legal notice and a privacy policy compliant with law 09-08.</li>
</ul>

<h2 id="ce-qui-fait-monter">What raises the price in Rabat</h2>
<ol>
<li><strong>Bilingual content.</strong> Many Rabat businesses address a French-speaking and Arabic-speaking audience, sometimes English-speaking too. Each added language needs an adapted layout and texts.</li>
<li><strong>The number of pages.</strong> A firm that presents ten areas of practice needs ten pages, not three.</li>
<li><strong>Extra features</strong>: appointment booking, client area, portfolio, blog.</li>
<li><strong>Copywriting.</strong> Texts written for your clients and for Google, rather than copied from elsewhere, take time but make the difference.</li>
</ol>

<h2 id="nos-prix">Our prices for Rabat businesses</h2>
<p>Based in Kénitra, less than an hour from Rabat, we apply the same prices across the whole region. The <strong>Showcase Site</strong> costs <strong>{{prix:vitrine}} MAD</strong>: 3 custom pages, basic SEO and one year of hosting included, with payment in installments.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 custom page, delivered within 24 hours</small></a>
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>Custom Website</span><strong>from {{prix:ecommerce}} MAD</strong><small>Online store or features of your choice, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Pack</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>
<p>We work with you by video call, by phone or in person. To learn more about how we work in the capital, see our page (in French) on <a href="../../creation-site-web-rabat.html">website design in Rabat</a>.</p>

<h2 id="eviter">How to avoid paying twice</h2>
<p>Always ask, in writing: who owns the domain name, what the second year costs, whether you can edit your texts yourself, and what is planned for SEO. A cheap showcase website that cannot evolve often ends up being rebuilt from scratch.</p>$amw$ where slug = $amw$prix-site-vitrine-rabat$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="trois-types">The three types of apps</h2>
<ul>
<li><strong>A web app</strong> opens in the browser, on phones and computers alike. No download, no app store, a single version to maintain. Ideal for a client area, a management tool or order taking.</li>
<li><strong>An installable app</strong> (called a PWA) is a web app that can be added to the home screen and can partly work offline. It looks like a classic app, without going through the app stores.</li>
<li><strong>A native app</strong>, published on the App Store and Google Play, can access all the phone's features. It requires more development, testing and maintenance.</li>
</ul>

<h2 id="ce-qui-fait-le-prix">What drives the price</h2>
<ol>
<li><strong>The number of screens and user flows.</strong> An app with three screens and one with thirty are completely different.</li>
<li><strong>User accounts</strong>: login, roles (client, employee, administrator), forgotten password.</li>
<li><strong>Payments</strong> and subscriptions.</li>
<li><strong>Connections with other tools</strong>: website, CRM, accounting, WhatsApp, SMS.</li>
<li><strong>The dashboard</strong> to manage data without calling a developer.</li>
<li><strong>Publishing on the app stores</strong> and regular updates, for a native app.</li>
</ol>

<h2 id="stores">App store fees</h2>
<p>Publishing a native app also requires developer accounts: Google Play charges a one-time registration fee, and Apple an annual developer program membership. The stores also take a commission on some in-app purchases. A web or installable app avoids these fees.</p>

<h2 id="demarrer">How to start without overspending</h2>
<p>Start with the simplest version that solves your main problem: often a web app with the two or three features that save you time every day. Use it for a few weeks with your clients or your team, then add what is really missing. It is the same logic as for a <a href="crm-pme-maroc.html">custom CRM</a>.</p>

<h2 id="nos-prix">Our prices</h2>
<p>Custom apps and CRMs are part of our <strong>Premium Pack</strong>, from <strong>{{prix:premium}} MAD</strong>. The exact price is set during a meeting, after we list the screens and features together.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>Landing page</span><strong>{{prix:landing}} MAD</strong><small>1 custom page, delivered within 24 hours</small></a>
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>Custom Website</span><strong>from {{prix:ecommerce}} MAD</strong><small>Online store or features of your choice, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Pack</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>$amw$, faq = $amw$[["Can a web app replace a mobile app?", "In many cases, yes: client area, order taking, case tracking, internal tools. It opens on every phone without a download. A native app is mainly justified if you need advanced phone features."], ["How much does an app cost at AMweb?", "Apps are part of the Premium Pack, from {{prix:premium}} MAD. The exact price depends on the screens and features, and is set during a meeting."]]$amw$::jsonb where slug = $amw$prix-application-mobile-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="ce-que-c-est">What SEO covers</h2>
<p><a href="https://en.wikipedia.org/wiki/Search_engine_optimization" target="_blank" rel="noopener">Search engine optimization</a> covers everything that helps your website appear in Google's free results. For a Moroccan business, it includes four main areas:</p>
<ol>
<li><strong>Technical</strong>: speed, mobile display, HTTPS, sitemap, pages properly indexed in Google Search Console and Bing.</li>
<li><strong>Content</strong>: one page per service, city or trade, and articles that answer your clients' questions.</li>
<li><strong>Local</strong>: the Google Business Profile listing, reviews, the same contact details everywhere, Moroccan directories.</li>
<li><strong>Reputation</strong>: links and mentions from other serious websites.</li>
</ol>

<h2 id="facturation">How SEO is billed</h2>
<ul>
<li><strong>Starter SEO</strong>, included when the website is built: structure, titles, descriptions, speed, submission to Google. It is the foundation, and it should always be included.</li>
<li><strong>A one-off service</strong>: an audit and a set of fixes, an optimized Google listing, a batch of pages or articles.</li>
<li><strong>Monthly follow-up</strong>: regular content, ranking tracking, review management, adjustments. SEO results build up over several months.</li>
</ul>

<h2 id="a-fuir">Promises to run away from</h2>
<ul>
<li><strong>"Guaranteed first place on Google."</strong> Nobody controls Google's rankings: it is a promise no one can keep.</li>
<li><strong>"Hundreds of links in a week."</strong> These mass-bought links can make your website drop.</li>
<li><strong>Hidden text or text stuffed with keywords.</strong> Google detects it and penalizes it.</li>
<li><strong>No reports.</strong> A serious service shows you what was done, and the results in Search Console.</li>
</ul>

<h2 id="mesurer">How to measure results</h2>
<p>Ask for access to Google Search Console and Google Analytics, in your own name. There you will see the searches that bring you visitors, your average position and the number of inquiries received. The right indicator is not a single position, but the number of clients who came from Google.</p>

<h2 id="chez-amweb">At AMweb</h2>
<p>Basic SEO is included in the <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong>, and advanced SEO in the <strong>Custom Website</strong> and the <strong>Premium Pack</strong>. For an existing website, start with our <a href="../index.html#audit">free audit in 48 hours</a>: it shows what is costing you visitors, before you spend anything.</p>$amw$, faq = $amw$[["Is SEO included when a website is built?", "Basic SEO should always be: structure, titles, descriptions, speed and submission to Google. At AMweb, it is included in every package, and advanced SEO in the Custom Website and the Premium Pack."], ["How long does it take to see SEO results?", "The first effects often appear after a few weeks, and solid results build up over several months, depending on the competition and the quality of the content."]]$amw$::jsonb where slug = $amw$prix-referencement-seo-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="deux-modes">The two main payment methods</h2>
<ul>
<li><strong>Cash on delivery</strong> is still very common: the customer pays the courier on receipt. It reassures buyers who are discovering your store, but it exposes you to refusals at the door.</li>
<li><strong>Card payment</strong> collects the order immediately. It is essential for customers abroad and practical for deposits (bookings, made-to-order cakes, rentals).</li>
</ul>
<p>Most Moroccan stores offer both and let the customer choose.</p>

<h2 id="cmi">The role of the CMI</h2>
<p>In Morocco, accepting bank cards online goes through the <a href="https://www.cmi.co.ma/" target="_blank" rel="noopener">Centre Monétique Interbancaire (CMI)</a>, together with your bank. In practice, your website redirects the customer to a secure payment page, then receives the transaction confirmation. Your website never sees the full card number.</p>

<h2 id="demarches">The steps to plan</h2>
<ol>
<li><strong>A registered company</strong> and a business bank account in its name.</li>
<li><strong>A request to your bank</strong> for an online payment acceptance contract. Documents and timelines vary between banks: ask early.</li>
<li><strong>A compliant website</strong>: HTTPS, terms of sale, delivery and returns policy, legal notice and privacy policy.</li>
<li><strong>Integration and testing</strong> of the payment module on your website, before opening to the public.</li>
</ol>
<p>The fees on each payment are negotiated with your bank: build them into your prices.</p>

<h2 id="livraison">Making cash on delivery work</h2>
<ul>
<li>Confirm each order by phone or WhatsApp before shipping.</li>
<li>Show delivery fees and times clearly before the order.</li>
<li>Track refusals per customer: beyond a certain number, ask for a deposit.</li>
</ul>
<p>Our advice on <a href="vendre-en-ligne-au-maroc.html">selling online in Morocco</a> also covers delivery and the legal framework.</p>

<h2 id="notre-conseil">Our advice</h2>
<p>Launch your store with cash on delivery while your bank request moves forward, then add card payment. Our <strong>Custom Website</strong> from <strong>{{prix:ecommerce}} MAD</strong> is ready for both methods. See also the <a href="prix-site-e-commerce-maroc.html">price of an e-commerce website in Morocco</a>.</p>$amw$ where slug = $amw$paiement-en-ligne-site-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="instagram">What Instagram does very well</h2>
<ul>
<li><strong>Getting your products discovered</strong> through photos, videos and the accounts that share them.</li>
<li><strong>Building a relationship</strong> with your customers: stories, messages, new arrivals.</li>
<li><strong>Starting with no budget</strong>: opening an account is free.</li>
</ul>

<h2 id="limites">Its limits</h2>
<ul>
<li><strong>You do not control the storefront.</strong> The platform's rules change, so does the reach of your posts, and an account can be restricted or hacked.</li>
<li><strong>Every sale takes messages.</strong> "Price?", "available?", "delivery to Rabat?": answering takes hours, and many customers give up.</li>
<li><strong>Little visibility on Google.</strong> Someone searching for "evening dress Kénitra" or "pet food delivery Salé" rarely finds your account.</li>
</ul>

<h2 id="site">What a website brings</h2>
<ul>
<li><strong>It belongs to you</strong>: your domain name, your pages, your customer data.</li>
<li><strong>It answers questions on its own</strong>: prices, sizes, stock, delivery, payment.</li>
<li><strong>It takes orders</strong> day and night, with cash on delivery or card payment.</li>
<li><strong>It appears on Google</strong>, where customers search with the intent to buy.</li>
</ul>

<h2 id="ensemble">The right strategy: both together</h2>
<ol>
<li>Instagram and TikTok attract attention with your best photos and videos.</li>
<li>The link in bio and every post lead to the product page on your website.</li>
<li>The website closes the sale, without ten messages.</li>
<li>Google also brings you customers who did not know you.</li>
</ol>

<h2 id="par-ou-commencer">Where to start</h2>
<p>If you already sell well on Instagram, a <strong>Custom Website</strong> from <strong>{{prix:ecommerce}} MAD</strong> will save you time from the first month. If you mainly want to be found and contacted, a <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong> is enough. See also our page (in French) for <a href="../../creation-site-web-boutique-vetements.html">clothing stores</a> and our comparison <a href="site-vitrine-ou-e-commerce.html">showcase website or online store</a>.</p>$amw$ where slug = $amw$site-web-ou-instagram-maroc$amw$ and lang = $amw$en$amw$;
update public.articles set description = $amw$كم يكلف متجر إلكتروني في المغرب سنة 2026؟ ما الذي يحدد السعر، والمصاريف التي يجب توقعها بعد الإطلاق، وموقعنا حسب الطلب ابتداءً من {{prix:ecommerce}} درهم.$amw$, corps = $amw$<h2 id="ce-qui-est-inclus">ما يجب أن يتضمنه المتجر الإلكتروني</h2>
<p>موقع <a href="https://ar.wikipedia.org/wiki/%D8%AA%D8%AC%D8%A7%D8%B1%D8%A9_%D8%A5%D9%84%D9%83%D8%AA%D8%B1%D9%88%D9%86%D9%8A%D8%A9" target="_blank" rel="noopener">التجارة الإلكترونية</a> الحقيقي لا يقتصر على صور المنتجات. لكي تبيع دون أن تضيع وقتك، يجب أن يوفر على الأقل:</p>
<ul>
<li><strong>كتالوجاً</strong> بفئات وفلاتر ومتغيرات (المقاس، اللون) ومخزون؛</li>
<li><strong>سلة وطلباً</strong> بسيطين على الهاتف، دون إلزام بإنشاء حساب؛</li>
<li><strong>طرق الأداء</strong> المستعملة في المغرب: الدفع عند الاستلام، والأداء بالبطاقة إن رغبت في ذلك؛</li>
<li><strong>لوحة تحكم</strong> لتتبع الطلبات وتغيير سعر أو إضافة منتج بنفسك؛</li>
<li><strong>الصفحات الإلزامية</strong>: شروط البيع، التوصيل والإرجاع، الخصوصية.</li>
</ul>

<h2 id="ce-qui-fait-varier">ما الذي يغيّر السعر</h2>
<ol>
<li><strong>عدد المنتجات ودرجة تعقيدها.</strong> عشرة منتجات بدون متغيرات لا تتطلب العمل نفسه الذي تتطلبه خمسمائة مرجع بمقاسات وألوان. الاستيراد من ملف Excel يوفر الكثير من الوقت.</li>
<li><strong>الأداء بالبطاقة.</strong> يتطلب عقداً مع بنكك ومع CMI، ثم دمج الوحدة واختبارها. يشرح دليلنا حول <a href="paiement-en-ligne-site-maroc.html">الأداء الإلكتروني في المغرب</a> الخطوات بالتفصيل.</li>
<li><strong>التوصيل.</strong> رسوم حسب المدينة أو الحي، الاستلام من المحل، الربط مع شركة توصيل: كل قاعدة تضاف إلى الإعدادات.</li>
<li><strong>اللغات.</strong> موقع بالفرنسية والعربية يتطلب تصميماً من اليمين إلى اليسار وبطاقات منتجات مترجمة.</li>
<li><strong>التصميم.</strong> متجر حسب الطلب وبألوانك يكلف أكثر من قالب معدَّل بالكاد، لكنه يمنح ثقة أكبر.</li>
</ol>

<h2 id="frais-apres">المصاريف التي يجب توقعها بعد الإطلاق</h2>
<p>سعر الموقع ليس إلا جزءاً من الميزانية. قبل أن تبدأ، احسب أيضاً:</p>
<ul>
<li><strong>تجديد</strong> اسم النطاق والاستضافة بعد السنة الأولى؛</li>
<li><strong>العمولات البنكية</strong> على الأداء بالبطاقة، التي تتفاوض عليها مع بنكك؛</li>
<li><strong>التوصيل</strong> والإرجاع، خاصة مع الدفع عند الاستلام؛</li>
<li><strong>صور</strong> منتجاتك، التي تصنع جزءاً كبيراً من المبيعات؛</li>
<li><strong>الإعلانات</strong> (Instagram وTikTok وGoogle) خلال الأشهر الأولى، ريثما يأخذ تحسين محركات البحث المشعل.</li>
</ul>

<h2 id="nos-prix">أسعارنا</h2>
<p>في AMweb، يبدأ <strong>الموقع حسب الطلب</strong>، مع المتجر الإلكتروني، من <strong>{{prix:ecommerce}} درهم</strong>، مع الكتالوج والسلة والأداء المدمج ولوحة التحكم وتحسين متقدم لمحركات البحث. السعر نفسه في القنيطرة والرباط وسلا وفي كل المغرب، مع تسهيلات في الأداء.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>صفحة هبوط</span><strong>{{prix:landing}} MAD</strong><small>صفحة واحدة حسب الطلب، تُسلَّم خلال 24 ساعة كحد أقصى</small></a>
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>موقع حسب الطلب</span><strong>{{prix:ecommerce}}+ MAD</strong><small>متجر إلكتروني أو وظائف حسب اختيارك، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>باقة بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>
<p>لديك نشاط محدد؟ اطلع على صفحاتنا (بالفرنسية) الخاصة بـ<a href="../../creation-site-web-boutique-vetements.html">محلات الملابس</a> و<a href="../../creation-site-web-parapharmacie.html">الصيدليات شبه الطبية</a> و<a href="../../creation-site-web-animalerie.html">متاجر الحيوانات الأليفة</a>.</p>

<h2 id="comparer">كيف تقارن بين عرضَي سعر</h2>
<p>ضع العرضين جنباً إلى جنب وتحقق، سطراً بسطر: عدد المنتجات المدمجة، طرق الأداء، التكوين على لوحة التحكم، مدة الاستضافة المشمولة، سعر السنة الثانية، ومن يملك اسم النطاق. العرض الأرخص في البداية يصبح غالباً الأغلى إذا كان كل تعديل يُؤدّى عنه على حدة.</p>$amw$, faq = $amw$[["كم يكلف متجر إلكتروني في المغرب؟", "في AMweb، يبدأ الموقع حسب الطلب، مع المتجر الإلكتروني، من {{prix:ecommerce}} درهم، مع الكتالوج والسلة والأداء المدمج ولوحة التحكم. تختلف عروض السوق كثيراً حسب عدد المنتجات وطرق الأداء والتصميم."], ["هل يمكن إطلاق متجر بالدفع عند الاستلام فقط؟", "نعم، بل هو الطريقة الأكثر استعمالاً في المغرب. يمكن إضافة الأداء بالبطاقة لاحقاً، بعد توقيع العقد مع بنكك."], ["كم من الوقت يلزم لإنشاء متجر إلكتروني؟", "عادة بضعة أسابيع، حسب عدد المنتجات وسرعة التوصل بالصور والنصوص."]]$amw$::jsonb where slug = $amw$prix-site-e-commerce-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="comment-on-cherche">كيف يبحث الزبائن عن مطعم</h2>
<p>عمليات البحث قصيرة وتتم غالباً قبيل الوجبة: «تاكوس القنيطرة»، «مطعم عائلي القنيطرة»، «مطعم مفتوح الآن». يجيب Google بخريطة وبضعة عناوين. العناوين التي تظهر هي التي يفهم Google قائمتها وأوقاتها وموقعها أفضل من غيرها، والتي لها تقييمات جيدة.</p>
<p>موقعك و<a href="apparaitre-sur-google-maps-kenitra.html">بطاقتك على خرائط Google</a> يعملان إذن معاً: البطاقة تجذب النظر، والموقع يُقنع ويدفع إلى الحجز أو الطلب.</p>

<h2 id="checklist">قائمة التحقق لموقع مطعم جيد</h2>
<ol>
<li><strong>قائمة طعام نصية، لا ملف PDF.</strong> الأطباق، الأسعار، الصور. ملف PDF صعب القراءة على الهاتف وGoogle يفهمه بشكل سيئ.</li>
<li><strong>أوقات عمل محيّنة</strong>، بما فيها أوقات رمضان والأعياد، ومتطابقة بين الموقع وGoogle.</li>
<li><strong>زر للاتصال</strong> وزر واتساب، ظاهران منذ فتح الصفحة.</li>
<li><strong>الحجز</strong>: استمارة بسيطة، أو رسالة واتساب جاهزة.</li>
<li><strong>التوصيل والطلبات المحمولة</strong>: مناطقك، أو روابط نحو منصاتك.</li>
<li><strong>العنوان مع خريطة</strong>، والحي (المعمورة، بئر الرامي، وسط المدينة...) وموقف السيارات.</li>
<li><strong>صور حقيقية</strong> لأطباقك وقاعتك.</li>
<li><strong>قائمة طعام برمز QR</strong> على الطاولات، تفتح القائمة نفسها المحيّنة دائماً. اطلع على مقالنا حول <a href="menu-qr-code-restaurant-maroc.html">قائمة الطعام برمز QR</a>.</li>
</ol>

<h2 id="erreurs">الأخطاء التي تُفقدك الزبائن</h2>
<ul>
<li>موقع بطيء يحتاج عدة ثوانٍ ليظهر على شبكة 4G.</li>
<li>أسعار لم تعد مطابقة للقائمة الحقيقية.</li>
<li>رقم هاتف لا يجيب أو حساب واتساب لا يُطّلع عليه أبداً.</li>
<li>أوقات عمل مختلفة بين الموقع وGoogle وInstagram.</li>
</ul>

<h2 id="kenitra">ما يهم أكثر في القنيطرة</h2>
<p>تضم القنيطرة الكثير من الطلبة والعائلات وموظفي المناطق الصناعية، ويجذب الصيف الناس نحو المهدية. حسب زبائنك، أبرز عروض الطلبة، أو الركن العائلي، أو وجبات الغداء للشركات، أو أوقات الصيف. الموقع الذي يخاطب زبائنك الحقيقيين يحقق نتائج أفضل من موقع عام.</p>

<h2 id="budget">ما هي الميزانية؟</h2>
<p>بالنسبة لأغلب المطاعم، يكفي <strong>موقع تعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong>: قائمة الطعام، الحجز، أوقات العمل والظهور المحلي. وإذا أردت استقبال الطلبات عبر الإنترنت دون عمولة على كل طلب، فـ<strong>الموقع حسب الطلب</strong> ابتداءً من <strong>{{prix:ecommerce}} درهم</strong> هو الخطوة المنطقية التالية. كل التفاصيل في صفحتنا (بالفرنسية) حول <a href="../../creation-site-web-restaurant.html">تصميم مواقع المطاعم</a>.</p>$amw$ where slug = $amw$site-restaurant-kenitra$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="definition">ما هو الموقع التعريفي</h2>
<p>الموقع التعريفي يقدّم نشاطك ويجلب لك الطلبات: من أنت، ماذا تقترح، لماذا تختارك الزبائن وكيف يتواصلون معك. لا يبيع مباشرة عبر الإنترنت، على عكس <a href="prix-site-e-commerce-maroc.html">المتجر الإلكتروني</a>. بالنسبة لأغلب المكاتب وشركات الخدمات في العاصمة، هو نقطة الانطلاق المناسبة.</p>

<h2 id="inclus">ما يجب أن يشمله السعر</h2>
<ul>
<li><strong>تصميم حسب الطلب</strong>، بألوانك، ومُعدّ أولاً للهاتف.</li>
<li><strong>الصفحات الأساسية</strong>: الرئيسية، الخدمات، من نحن، اتصل بنا. صفحة لكل خدمة تساعد كثيراً في الظهور على Google.</li>
<li><strong>التحسين الأساسي لمحركات البحث</strong>: العناوين، الأوصاف، بنية واضحة، خريطة الموقع مرسلة إلى Google.</li>
<li><strong>وسائل التواصل</strong>: استمارة، واتساب، رقم هاتف قابل للنقر، خريطة.</li>
<li><strong>الاستضافة وHTTPS</strong> للسنة الأولى على الأقل.</li>
<li><strong>الصفحات القانونية</strong>: الإشعارات القانونية وسياسة خصوصية مطابقة للقانون 09-08.</li>
</ul>

<h2 id="ce-qui-fait-monter">ما الذي يرفع السعر في الرباط</h2>
<ol>
<li><strong>ازدواجية اللغة.</strong> كثير من شركات الرباط تخاطب جمهوراً فرنكوفونياً وعربياً، وأحياناً ناطقاً بالإنجليزية. كل لغة إضافية تتطلب تصميماً ونصوصاً ملائمة.</li>
<li><strong>عدد الصفحات.</strong> مكتب يقدّم عشرة مجالات تدخل يحتاج عشر صفحات، لا ثلاثاً.</li>
<li><strong>الوظائف الإضافية</strong>: حجز المواعيد، فضاء الزبون، معرض الإنجازات، مدونة.</li>
<li><strong>الكتابة.</strong> نصوص مكتوبة لزبائنك ولـGoogle، بدل نصوص منسوخة من مكان آخر، تتطلب وقتاً لكنها تصنع الفرق.</li>
</ol>

<h2 id="nos-prix">أسعارنا لشركات الرباط</h2>
<p>مقرنا في القنيطرة، على بعد أقل من ساعة من الرباط، ونطبّق الأسعار نفسها في كل الجهة. سعر <strong>الموقع التعريفي</strong> هو <strong>{{prix:vitrine}} درهم</strong>: 3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث واستضافة سنة مشمولة، مع تسهيلات في الأداء.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>صفحة هبوط</span><strong>{{prix:landing}} MAD</strong><small>صفحة واحدة حسب الطلب، تُسلَّم خلال 24 ساعة كحد أقصى</small></a>
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>موقع حسب الطلب</span><strong>{{prix:ecommerce}}+ MAD</strong><small>متجر إلكتروني أو وظائف حسب اختيارك، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>باقة بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>
<p>نعمل معك عبر مكالمة فيديو أو بالهاتف أو في موعد. لمعرفة المزيد عن طريقة عملنا في العاصمة، اطلع على صفحتنا (بالفرنسية) حول <a href="../../creation-site-web-rabat.html">إنشاء المواقع في الرباط</a>.</p>

<h2 id="eviter">كيف تتجنب الأداء مرتين</h2>
<p>اسأل دائماً، كتابةً: لمن يعود اسم النطاق، كم تكلف السنة الثانية، هل يمكنك تعديل نصوصك بنفسك، وما الذي يتضمنه العرض بخصوص الظهور على Google. موقع تعريفي رخيص لكن يستحيل تطويره ينتهي غالباً بإعادة إنجازه بالكامل.</p>$amw$ where slug = $amw$prix-site-vitrine-rabat$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="trois-types">الأنواع الثلاثة للتطبيقات</h2>
<ul>
<li><strong>تطبيق الويب</strong> يُفتح في المتصفح، على الهاتف كما على الحاسوب. لا تحميل، لا متجر تطبيقات، ونسخة واحدة للصيانة. مثالي لفضاء الزبائن أو أداة تسيير أو استقبال الطلبات.</li>
<li><strong>التطبيق القابل للتثبيت</strong> (ويسمى PWA) هو تطبيق ويب يُضاف إلى الشاشة الرئيسية ويمكن أن يعمل جزئياً دون اتصال. يشبه التطبيق الكلاسيكي، دون المرور عبر المتاجر.</li>
<li><strong>التطبيق الأصلي</strong>، المنشور على App Store وGoogle Play، يصل إلى كل وظائف الهاتف. يتطلب تطويراً واختبارات ومتابعة أكثر.</li>
</ul>

<h2 id="ce-qui-fait-le-prix">ما الذي يحدد السعر</h2>
<ol>
<li><strong>عدد الشاشات والمسارات.</strong> تطبيق بثلاث شاشات وآخر بثلاثين لا علاقة بينهما.</li>
<li><strong>حسابات المستخدمين</strong>: تسجيل الدخول، الأدوار (زبون، موظف، مسؤول)، نسيان كلمة المرور.</li>
<li><strong>الأداء</strong> والاشتراكات.</li>
<li><strong>الربط مع أدوات أخرى</strong>: الموقع، CRM، المحاسبة، واتساب، الرسائل القصيرة.</li>
<li><strong>لوحة التحكم</strong> لتسيير المعطيات دون المرور عبر مطوّر.</li>
<li><strong>النشر على المتاجر</strong> والتحديثات المنتظمة، بالنسبة للتطبيق الأصلي.</li>
</ol>

<h2 id="stores">رسوم المتاجر</h2>
<p>نشر تطبيق أصلي يتطلب أيضاً حسابات مطوّر: Google Play يفرض رسوم تسجيل لمرة واحدة، وApple اشتراكاً سنوياً في برنامج المطورين. وتقتطع المتاجر كذلك عمولة على بعض المشتريات داخل التطبيق. تطبيق الويب أو التطبيق القابل للتثبيت يجنّبك هذه الرسوم.</p>

<h2 id="demarrer">كيف تبدأ دون إنفاق كبير</h2>
<p>ابدأ بأبسط نسخة تحل مشكلتك الرئيسية: غالباً تطبيق ويب بوظيفتين أو ثلاث توفر لك الوقت كل يوم. استعمله بضعة أسابيع مع زبائنك أو فريقك، ثم أضف ما ينقص فعلاً. إنه المنطق نفسه المتبع في <a href="crm-pme-maroc.html">CRM حسب الطلب</a>.</p>

<h2 id="nos-prix">أسعارنا</h2>
<p>التطبيقات وأنظمة CRM حسب الطلب جزء من <strong>باقة بريميوم</strong>، ابتداءً من <strong>{{prix:premium}} درهم</strong>. يُحدَّد السعر الدقيق في موعد، بعد أن نحصي معاً الشاشات والوظائف.</p>
<div class="prose-prices">
  <a href="../offres.html#landing"><span>صفحة هبوط</span><strong>{{prix:landing}} MAD</strong><small>صفحة واحدة حسب الطلب، تُسلَّم خلال 24 ساعة كحد أقصى</small></a>
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>موقع حسب الطلب</span><strong>{{prix:ecommerce}}+ MAD</strong><small>متجر إلكتروني أو وظائف حسب اختيارك، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>باقة بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>$amw$, faq = $amw$[["هل يمكن لتطبيق الويب أن يعوّض تطبيق الهاتف؟", "في حالات كثيرة، نعم: فضاء الزبائن، استقبال الطلبات، تتبع الملفات، الأدوات الداخلية. يُفتح على كل الهواتف دون تحميل. التطبيق الأصلي مبرر أساساً إذا احتجت إلى وظائف متقدمة في الهاتف."], ["كم يكلف تطبيق لدى AMweb؟", "التطبيقات تندرج ضمن باقة بريميوم، ابتداءً من {{prix:premium}} درهم. السعر الدقيق يتوقف على الشاشات والوظائف، ويُحدَّد في موعد."]]$amw$::jsonb where slug = $amw$prix-application-mobile-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="ce-que-c-est">ما الذي يشمله SEO</h2>
<p><a href="https://ar.wikipedia.org/wiki/%D8%AA%D8%AD%D8%B3%D9%8A%D9%86_%D9%85%D8%AD%D8%B1%D9%83%D8%A7%D8%AA_%D8%A7%D9%84%D8%A8%D8%AD%D8%AB" target="_blank" rel="noopener">تحسين محركات البحث</a> يجمع كل ما يساعد موقعك على الظهور في النتائج المجانية لـGoogle. بالنسبة لشركة مغربية، يشمل أربعة أوراش كبرى:</p>
<ol>
<li><strong>التقنية</strong>: السرعة، العرض على الهاتف، HTTPS، خريطة الموقع، صفحات مفهرسة جيداً في Google Search Console وBing.</li>
<li><strong>المحتوى</strong>: صفحة لكل خدمة أو مدينة أو مهنة، ومقالات تجيب عن أسئلة زبائنك.</li>
<li><strong>المحلي</strong>: بطاقة Google Business Profile، التقييمات، المعلومات نفسها في كل مكان، الأدلة المغربية.</li>
<li><strong>السمعة</strong>: روابط وإشارات من مواقع أخرى جادة.</li>
</ol>

<h2 id="facturation">كيف يُحتسب SEO</h2>
<ul>
<li><strong>SEO الانطلاق</strong>، المشمول عند إنشاء الموقع: البنية، العناوين، الأوصاف، السرعة، الإرسال إلى Google. إنه الأساس، ويجب أن يكون مشمولاً دائماً.</li>
<li><strong>الخدمة الظرفية</strong>: تدقيق وسلسلة تصحيحات، بطاقة Google محسّنة، مجموعة صفحات أو مقالات.</li>
<li><strong>المتابعة الشهرية</strong>: محتوى منتظم، تتبع المراتب، تسيير التقييمات، تعديلات. نتائج SEO تُبنى على مدى عدة أشهر.</li>
</ul>

<h2 id="a-fuir">الوعود التي يجب الحذر منها</h2>
<ul>
<li><strong>«المرتبة الأولى مضمونة على Google».</strong> لا أحد يتحكم في ترتيب Google: إنه وعد مستحيل الوفاء به.</li>
<li><strong>«مئات الروابط في أسبوع».</strong> هذه الروابط المشتراة بالجملة قد تُسقط موقعك.</li>
<li><strong>نصوص مخفية أو محشوة بالكلمات المفتاحية.</strong> Google يكتشفها ويعاقب عليها.</li>
<li><strong>غياب التقارير.</strong> الخدمة الجادة تُريك ما تم إنجازه، والنتائج في Search Console.</li>
</ul>

<h2 id="mesurer">كيف تقيس النتائج</h2>
<p>اطلب الولوج إلى Google Search Console وGoogle Analytics، باسمك. ستجد فيهما عمليات البحث التي تجلب لك الزوار، ومرتبتك المتوسطة وعدد الطلبات المتوصل بها. المؤشر الصحيح ليس مرتبة معزولة، بل عدد الزبائن القادمين من Google.</p>

<h2 id="chez-amweb">لدى AMweb</h2>
<p>التحسين الأساسي لمحركات البحث مشمول في <strong>الموقع التعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong>، والتحسين المتقدم في <strong>الموقع حسب الطلب</strong> و<strong>باقة بريميوم</strong>. بالنسبة لموقع موجود، ابدأ بـ<a href="../index.html#audit">تدقيقنا المجاني خلال 48 ساعة</a>: يُظهر ما يُفقدك الزوار، قبل أي إنفاق.</p>$amw$, faq = $amw$[["هل تحسين محركات البحث مشمول عند إنشاء الموقع؟", "يجب أن يكون التحسين الأساسي مشمولاً دائماً: البنية، العناوين، الأوصاف، السرعة والإرسال إلى Google. لدى AMweb، هو مشمول في كل العروض، والتحسين المتقدم في الموقع حسب الطلب وباقة بريميوم."], ["متى تظهر نتائج SEO؟", "تظهر الآثار الأولى غالباً بعد بضعة أسابيع، والنتائج المتينة تُبنى على مدى عدة أشهر، حسب المنافسة وجودة المحتوى."]]$amw$::jsonb where slug = $amw$prix-referencement-seo-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="deux-modes">طريقتا الأداء الرئيسيتان</h2>
<ul>
<li><strong>الدفع عند الاستلام</strong> ما زال منتشراً جداً: يؤدي الزبون للموزّع عند التسلّم. يطمئن المشترين الذين يكتشفون متجرك، لكنه يعرّضك للرفض عند الباب.</li>
<li><strong>الأداء بالبطاقة</strong> يحصّل قيمة الطلب فوراً. وهو ضروري للزبائن في الخارج وعملي للتسبيقات (الحجوزات، الحلويات حسب الطلب، الكراء).</li>
</ul>
<p>أغلب المتاجر المغربية تقترح الطريقتين، وتترك للزبون حرية الاختيار.</p>

<h2 id="cmi">دور CMI</h2>
<p>في المغرب، يمر قبول البطاقات البنكية عبر الإنترنت من خلال <a href="https://www.cmi.co.ma/" target="_blank" rel="noopener">المركز النقدي بين البنوك (CMI)</a>، بتنسيق مع بنكك. عملياً، يحوّل موقعك الزبون إلى صفحة أداء آمنة، ثم يتوصل بتأكيد العملية. موقعك لا يرى أبداً رقم البطاقة كاملاً.</p>

<h2 id="demarches">الإجراءات الواجب توقعها</h2>
<ol>
<li><strong>شركة مسجلة</strong> وحساب بنكي مهني باسمها.</li>
<li><strong>طلب لدى بنكك</strong> للحصول على عقد قبول الأداء الإلكتروني. تختلف الوثائق والآجال من بنك لآخر: استفسر مبكراً.</li>
<li><strong>موقع مطابق</strong>: HTTPS، شروط البيع العامة، سياسة التوصيل والإرجاع، الإشعارات القانونية والخصوصية.</li>
<li><strong>الدمج والاختبار</strong> لوحدة الأداء على موقعك، قبل فتحه للعموم.</li>
</ol>
<p>العمولات على كل عملية أداء يُتفاوض عليها مع بنكك: أدرجها في أسعارك.</p>

<h2 id="livraison">إنجاح الدفع عند الاستلام</h2>
<ul>
<li>أكّد كل طلب بالهاتف أو عبر واتساب قبل الإرسال.</li>
<li>اعرض بوضوح رسوم وآجال التوصيل قبل الطلب.</li>
<li>تتبّع حالات الرفض لكل زبون: بعد عدد معين، اطلب تسبيقاً.</li>
</ul>
<p>نصائحنا حول <a href="vendre-en-ligne-au-maroc.html">البيع عبر الإنترنت في المغرب</a> تتناول أيضاً التوصيل والإطار القانوني.</p>

<h2 id="notre-conseil">نصيحتنا</h2>
<p>أطلق متجرك بالدفع عند الاستلام بينما يتقدم طلبك لدى البنك، ثم أضف البطاقة. <strong>الموقع حسب الطلب</strong> لدينا ابتداءً من <strong>{{prix:ecommerce}} درهم</strong> جاهز للطريقتين. اطلع أيضاً على <a href="prix-site-e-commerce-maroc.html">سعر المتجر الإلكتروني في المغرب</a>.</p>$amw$ where slug = $amw$paiement-en-ligne-site-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="instagram">ما يتقنه Instagram</h2>
<ul>
<li><strong>التعريف</strong> بمنتجاتك بفضل الصور والفيديوهات والحسابات التي تشاركها.</li>
<li><strong>بناء علاقة</strong> مع زبائنك: القصص، الرسائل، الجديد.</li>
<li><strong>البدء دون ميزانية</strong>: فتح حساب مجاني.</li>
</ul>

<h2 id="limites">حدوده</h2>
<ul>
<li><strong>أنت لا تتحكم في الواجهة.</strong> قواعد المنصة تتغير، ومعها مدى وصول منشوراتك، وقد يُقيَّد الحساب أو يُخترق.</li>
<li><strong>كل عملية بيع تتطلب رسائل.</strong> «الثمن؟»، «متوفر؟»، «التوصيل إلى الرباط؟»: الإجابة تأخذ ساعات، وكثير من الزبائن يتراجعون.</li>
<li><strong>ظهور ضعيف على Google.</strong> من يبحث عن «فستان سهرة القنيطرة» أو «أكل الحيوانات توصيل سلا» نادراً ما يجد حسابك.</li>
</ul>

<h2 id="site">ما يضيفه الموقع الإلكتروني</h2>
<ul>
<li><strong>إنه ملكك</strong>: اسم نطاقك، صفحاتك، معطيات زبائنك.</li>
<li><strong>يجيب وحده</strong> عن الأسئلة: الأسعار، المقاسات، المخزون، التوصيل، الأداء.</li>
<li><strong>يستقبل الطلبات</strong> ليلاً ونهاراً، بالدفع عند الاستلام أو بالبطاقة.</li>
<li><strong>يظهر على Google</strong>، حيث يبحث الزبائن بنية الشراء.</li>
</ul>

<h2 id="ensemble">الاستراتيجية الصحيحة: الاثنان معاً</h2>
<ol>
<li>Instagram وTikTok يجذبان الانتباه بأفضل صورك وفيديوهاتك.</li>
<li>الرابط في السيرة وكل منشور يحيلان إلى صفحة المنتج على موقعك.</li>
<li>الموقع يُتمّ البيع، دون عشر رسائل.</li>
<li>Google يجلب لك فوق ذلك زبائن لم يكونوا يعرفونك.</li>
</ol>

<h2 id="par-ou-commencer">من أين تبدأ</h2>
<p>إذا كنت تبيع جيداً على Instagram، فـ<strong>الموقع حسب الطلب</strong> ابتداءً من <strong>{{prix:ecommerce}} درهم</strong> سيوفر لك الوقت منذ الشهر الأول. وإذا كنت تريد أساساً أن يجدك الزبائن ويتواصلوا معك، فـ<strong>الموقع التعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong> يكفي. اطلع أيضاً على صفحتنا (بالفرنسية) الخاصة بـ<a href="../../creation-site-web-boutique-vetements.html">محلات الملابس</a> ومقارنتنا <a href="site-vitrine-ou-e-commerce.html">موقع تعريفي أم متجر إلكتروني</a>.</p>$amw$ where slug = $amw$site-web-ou-instagram-maroc$amw$ and lang = $amw$ar$amw$;
update public.articles set corps = $amw$<h2 id="dates">Quand commence le Ramadan 2027 ?</h2>
<p>Selon les calculs astronomiques, le Ramadan 1448 devrait commencer au Maroc vers le <strong>lundi 8 février 2027</strong>, et l'Aïd al-Fitr tomber début mars. La date officielle est annoncée par le ministère des Habous et des Affaires islamiques après l'observation du croissant lunaire. Ces dates restent donc prévisionnelles, mais elles suffisent pour s'organiser.</p>
<p>Pourquoi s'y prendre dès décembre ? Parce qu'une nouvelle page met souvent plusieurs semaines à être bien positionnée sur Google. Une page publiée la veille du Ramadan arrive trop tard.</p>

<h2 id="recherches">Ce que vos clients cherchent pendant le Ramadan</h2>
<ul>
<li><strong>Le ftour et le shour</strong> : « ftour Kénitra », « menu ftour Rabat », « restaurant ouvert après le ftour ».</li>
<li><strong>Les pâtisseries et les commandes</strong> : chebakia, briouates, sellou, plateaux à commander à l'avance.</li>
<li><strong>Les horaires</strong> : qui est ouvert le soir, jusqu'à quelle heure, et qui livre avant la rupture du jeûne.</li>
<li><strong>L'Aïd</strong> : tenues traditionnelles, cadeaux, coiffure et soins de beauté, réservations les derniers jours.</li>
</ul>

<h2 id="fiche-google">Votre fiche Google</h2>
<ol>
<li><strong>Changez vos horaires pour tout le mois.</strong> Les horaires exceptionnels de Google couvrent au maximum six jours de suite : pour un mois entier, modifiez vos horaires habituels, puis remettez-les à la fin du Ramadan.</li>
<li><strong>Utilisez les horaires exceptionnels pour l'Aïd</strong>, une fois la date annoncée (voir l'<a href="https://support.google.com/business/answer/6303076?hl=fr" target="_blank" rel="noopener">aide Google</a>).</li>
<li><strong>Publiez une actualité</strong> : votre menu ftour, vos plateaux, vos créneaux de livraison, avec de vraies photos.</li>
<li><strong>Répondez aux avis</strong> pendant le mois : l'affluence augmente, et les futurs clients lisent vos réponses.</li>
</ol>
<p>Le détail pour optimiser votre fiche est dans notre guide pour <a href="apparaitre-sur-google-maps-kenitra.html">apparaître sur Google Maps</a>.</p>

<h2 id="site">Votre site</h2>
<ul>
<li><strong>Une page Ramadan</strong> avec votre menu ftour ou vos plateaux, les prix, les horaires et un bouton pour commander. Gardez la même adresse d'une année sur l'autre et mettez-la simplement à jour : elle gagne en ancienneté et remonte plus vite.</li>
<li><strong>La commande à l'avance</strong> : un formulaire ou un message WhatsApp déjà rédigé, avec le jour et l'heure de retrait.</li>
<li><strong>La livraison</strong> : vos zones, vos créneaux et l'heure limite pour être livré avant le ftour.</li>
<li><strong>Le paiement</strong> : à la livraison, ou en ligne pour les commandes importantes (voir notre article sur le <a href="paiement-en-ligne-site-maroc.html">paiement en ligne au Maroc</a>).</li>
<li><strong>Pour les boutiques</strong> : une sélection Aïd et la date limite de commande pour être livré à temps.</li>
</ul>

<h2 id="calendrier">Le calendrier à suivre</h2>
<ol>
<li><strong>Décembre</strong> : choisissez vos offres, préparez vos photos et vos prix.</li>
<li><strong>Début janvier</strong> : mettez en ligne votre page Ramadan pour qu'elle ait le temps d'être indexée.</li>
<li><strong>Fin janvier</strong> : publication sur votre fiche Google, annonces sur Instagram et WhatsApp.</li>
<li><strong>Dès l'annonce officielle</strong> : changez vos horaires sur Google et sur votre site.</li>
<li><strong>Avant l'Aïd</strong> : horaires exceptionnels, puis retour aux horaires normaux après la fête.</li>
</ol>

<h2 id="chez-amweb">Chez AMweb</h2>
<p>Nous pouvons ajouter une page Ramadan à votre site existant ou créer votre site avant le mois sacré : un <strong>Site Vitrine</strong> à <strong>{{prix:vitrine}} MAD</strong> pour présenter votre menu et vos horaires, ou un <strong>Site sur mesure</strong> dès <strong>{{prix:ecommerce}} MAD</strong> pour prendre les commandes en ligne. Voir nos pages pour les <a href="../creation-site-web-restaurant.html">restaurants</a>, les <a href="../creation-site-web-boulangerie-patisserie.html">boulangeries et pâtisseries</a>, les <a href="../creation-site-web-traiteur.html">traiteurs</a> et les <a href="../creation-site-web-boutique-vetements.html">boutiques de vêtements</a>, et notre check-list pour un <a href="site-restaurant-kenitra.html">site de restaurant</a>.</p>$amw$ where slug = $amw$preparer-ramadan-site-web-fiche-google$amw$ and lang = $amw$fr$amw$;
update public.articles set corps = $amw$<h2 id="dates">When does Ramadan 2027 start?</h2>
<p>According to astronomical calculations, Ramadan 1448 should start in Morocco around <strong>Monday 8 February 2027</strong>, with Eid al-Fitr in early March. The official date is announced by the Ministry of Habous and Islamic Affairs after the crescent moon is sighted. These dates are therefore provisional, but good enough to plan.</p>
<p>Why start in December? Because a new page often needs several weeks to rank well on Google. A page published the day before Ramadan arrives too late.</p>

<h2 id="recherches">What your customers search for during Ramadan</h2>
<ul>
<li><strong>Ftour and shour</strong>: "ftour Kénitra", "ftour menu Rabat", "restaurant open after ftour".</li>
<li><strong>Pastries and pre-orders</strong>: chebakia, briouates, sellou, trays ordered in advance.</li>
<li><strong>Opening hours</strong>: who is open in the evening, until when, and who delivers before the fast is broken.</li>
<li><strong>Eid</strong>: traditional outfits, gifts, hair and beauty appointments, last-minute bookings.</li>
</ul>

<h2 id="fiche-google">Your Google listing</h2>
<ol>
<li><strong>Change your hours for the whole month.</strong> Google's special hours cover at most six consecutive days: for a whole month, edit your regular hours, then restore them when Ramadan ends.</li>
<li><strong>Use special hours for Eid</strong>, once the date is announced (see <a href="https://support.google.com/business/answer/6303076?hl=en" target="_blank" rel="noopener">Google's help</a>).</li>
<li><strong>Publish an update</strong>: your ftour menu, your trays, your delivery slots, with real photos.</li>
<li><strong>Reply to reviews</strong> during the month: traffic goes up, and future customers read your replies.</li>
</ol>
<p>For more on optimising your listing, read our guide to <a href="apparaitre-sur-google-maps-kenitra.html">appearing on Google Maps</a>.</p>

<h2 id="site">Your website</h2>
<ul>
<li><strong>A Ramadan page</strong> with your ftour menu or trays, prices, opening hours and an order button. Keep the same address every year and simply update it: it builds up seniority and ranks faster.</li>
<li><strong>Pre-orders</strong>: a form or a pre-written WhatsApp message, with the pick-up day and time.</li>
<li><strong>Delivery</strong>: your areas, your time slots and the cut-off time to be delivered before ftour.</li>
<li><strong>Payment</strong>: cash on delivery, or online for large orders (see our article on <a href="paiement-en-ligne-site-maroc.html">online payment in Morocco</a>).</li>
<li><strong>For shops</strong>: an Eid selection and the last order date to be delivered in time.</li>
</ul>

<h2 id="calendrier">The timeline to follow</h2>
<ol>
<li><strong>December</strong>: choose your offers, prepare your photos and prices.</li>
<li><strong>Early January</strong>: publish your Ramadan page so it has time to be indexed.</li>
<li><strong>Late January</strong>: post on your Google listing, announce on Instagram and WhatsApp.</li>
<li><strong>As soon as the official announcement is made</strong>: change your hours on Google and on your website.</li>
<li><strong>Before Eid</strong>: special hours, then back to normal hours after the celebration.</li>
</ol>

<h2 id="chez-amweb">At AMweb</h2>
<p>We can add a Ramadan page to your existing website or build your website before the holy month: a <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong> to present your menu and hours, or a <strong>Custom Website</strong> from <strong>{{prix:ecommerce}} MAD</strong> to take orders online. See our pages (in French) for <a href="../../creation-site-web-restaurant.html">restaurants</a>, <a href="../../creation-site-web-boulangerie-patisserie.html">bakeries and pastry shops</a>, <a href="../../creation-site-web-traiteur.html">caterers</a> and <a href="../../creation-site-web-boutique-vetements.html">clothing stores</a>, and our checklist for a <a href="site-restaurant-kenitra.html">restaurant website</a>.</p>$amw$ where slug = $amw$preparer-ramadan-site-web-fiche-google$amw$ and lang = $amw$en$amw$;
update public.articles set corps = $amw$<h2 id="dates">متى يبدأ رمضان 2027؟</h2>
<p>حسب الحسابات الفلكية، يُرتقب أن يبدأ رمضان 1448 في المغرب حوالي <strong>يوم الاثنين 8 فبراير 2027</strong>، وأن يكون عيد الفطر في بداية مارس. تعلن وزارة الأوقاف والشؤون الإسلامية التاريخ الرسمي بعد رؤية الهلال. هذه التواريخ إذن تقديرية، لكنها كافية للتنظيم.</p>
<p>لماذا البدء في دجنبر؟ لأن الصفحة الجديدة تحتاج غالباً عدة أسابيع لتحتل مرتبة جيدة على Google. الصفحة المنشورة عشية رمضان تصل متأخرة.</p>

<h2 id="recherches">ما الذي يبحث عنه زبائنك في رمضان</h2>
<ul>
<li><strong>الفطور والسحور</strong>: «فطور القنيطرة»، «قائمة الفطور الرباط»، «مطعم مفتوح بعد الفطور».</li>
<li><strong>الحلويات والطلبات المسبقة</strong>: الشباكية، البريوات، السلو، الصواني التي تُطلب مسبقاً.</li>
<li><strong>أوقات العمل</strong>: من يفتح في المساء، وإلى أي ساعة، ومن يوصل قبل الإفطار.</li>
<li><strong>العيد</strong>: الملابس التقليدية، الهدايا، الحلاقة والتجميل، حجوزات الأيام الأخيرة.</li>
</ul>

<h2 id="fiche-google">بطاقتك على Google</h2>
<ol>
<li><strong>غيّر أوقاتك للشهر كله.</strong> الأوقات الاستثنائية في Google تغطي ستة أيام متتالية على الأكثر: لشهر كامل، عدّل أوقاتك المعتادة ثم أعدها في نهاية رمضان.</li>
<li><strong>استعمل الأوقات الاستثنائية للعيد</strong> بعد إعلان التاريخ (انظر <a href="https://support.google.com/business/answer/6303076?hl=ar" target="_blank" rel="noopener">مساعدة Google</a>).</li>
<li><strong>انشر تحديثاً</strong>: قائمة الفطور، الصواني، أوقات التوصيل، مع صور حقيقية.</li>
<li><strong>ردّ على التقييمات</strong> خلال الشهر: الإقبال يرتفع، والزبائن المقبلون يقرؤون ردودك.</li>
</ol>
<p>تجد التفاصيل لتحسين بطاقتك في دليلنا لـ<a href="apparaitre-sur-google-maps-kenitra.html">الظهور على خرائط Google</a>.</p>

<h2 id="site">موقعك</h2>
<ul>
<li><strong>صفحة رمضان</strong> فيها قائمة الفطور أو الصواني، الأسعار، أوقات العمل وزر للطلب. احتفظ بالعنوان نفسه كل سنة وحدّثه فقط: يكتسب أقدمية ويصعد أسرع.</li>
<li><strong>الطلب المسبق</strong>: استمارة أو رسالة واتساب جاهزة، مع يوم وساعة الاستلام.</li>
<li><strong>التوصيل</strong>: مناطقك، أوقاتك، وآخر ساعة للتوصيل قبل الإفطار.</li>
<li><strong>الأداء</strong>: عند التسليم، أو عبر الإنترنت للطلبات الكبيرة (انظر مقالنا حول <a href="paiement-en-ligne-site-maroc.html">الأداء عبر الإنترنت في المغرب</a>).</li>
<li><strong>بالنسبة للمتاجر</strong>: تشكيلة خاصة بالعيد وآخر أجل للطلب ليصل في الوقت.</li>
</ul>

<h2 id="calendrier">الجدول الزمني</h2>
<ol>
<li><strong>دجنبر</strong>: اختر عروضك، وحضّر صورك وأسعارك.</li>
<li><strong>بداية يناير</strong>: انشر صفحة رمضان لتأخذ الوقت الكافي للفهرسة.</li>
<li><strong>نهاية يناير</strong>: منشور على بطاقتك في Google، وإعلانات على Instagram وواتساب.</li>
<li><strong>فور الإعلان الرسمي</strong>: غيّر أوقاتك على Google وعلى موقعك.</li>
<li><strong>قبل العيد</strong>: أوقات استثنائية، ثم العودة إلى الأوقات العادية بعد العيد.</li>
</ol>

<h2 id="chez-amweb">لدى AMweb</h2>
<p>يمكننا إضافة صفحة رمضان إلى موقعك الحالي أو إنشاء موقعك قبل الشهر الفضيل: <strong>موقع تعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong> لعرض قائمتك وأوقاتك، أو <strong>موقع حسب الطلب</strong> ابتداءً من <strong>{{prix:ecommerce}} درهم</strong> لاستقبال الطلبات عبر الإنترنت. اطلع على صفحاتنا (بالفرنسية) الخاصة بـ<a href="../../creation-site-web-restaurant.html">المطاعم</a> و<a href="../../creation-site-web-boulangerie-patisserie.html">المخابز ومحلات الحلويات</a> و<a href="../../creation-site-web-traiteur.html">الممونين</a> و<a href="../../creation-site-web-boutique-vetements.html">متاجر الملابس</a>، وعلى قائمة التحقق الخاصة بـ<a href="site-restaurant-kenitra.html">موقع المطعم</a>.</p>$amw$ where slug = $amw$preparer-ramadan-site-web-fiche-google$amw$ and lang = $amw$ar$amw$;
