-- AMweb: 2 new Conseils articles in French, English and Arabic (2026-11-27):
--   carte-fidelite-digitale-maroc, preparer-ramadan-site-web-fiche-google
-- Run once in Supabase > SQL Editor, then click "Publier" in the admin to rebuild the site.
-- Existing rows are kept (ON CONFLICT DO NOTHING).

insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$carte-fidelite-digitale-maroc$amw$, $amw$fr$amw$, 15, $amw$Carte de fidélité digitale au Maroc : le guide | AMweb$amw$, $amw$Carte de fidélité digitale : faire revenir vos clients au Maroc$amw$, $amw$Carte de fidélité digitale au Maroc : comment elle marche, quelles récompenses choisir, les erreurs à éviter et comment la relier à votre site et à Google.$amw$, $amw$Outils de gestion$amw$, $amw$apps$amw$, $amw$Un client qui revient vaut souvent plus qu'un nouveau client. La carte en papier à tamponner fait le travail, mais elle se perd, s'oublie et ne vous dit rien sur vos clients. La version digitale règle ces trois problèmes.$amw$, $amw$<h2 id="papier">Pourquoi la carte en papier ne suffit plus</h2>
<p>Dans un café, un salon de coiffure ou une parapharmacie, la carte à tampons est un classique. Elle a pourtant trois défauts : le client l'oublie à la maison, il la perd avant la récompense, et vous ne savez ni qui revient, ni à quelle fréquence. Un tampon se copie aussi facilement.</p>
<p>Une <strong>carte de fidélité digitale</strong> garde le même principe (acheter, cumuler, être récompensé) mais tout se passe sur le téléphone du client. Il ne peut plus l'oublier, et vous voyez enfin vos habitués.</p>

<h2 id="fonctionnement">Comment ça marche</h2>
<ol>
<li><strong>Le client s'inscrit en quelques secondes</strong>, en scannant un QR code posé en caisse. Rien à installer : sa carte s'ouvre dans le navigateur de son téléphone.</li>
<li><strong>À chaque achat, il cumule des points</strong> ou des passages, validés par vous ou votre équipe.</li>
<li><strong>Il suit son solde</strong> sur son téléphone et voit combien il lui reste avant sa récompense.</li>
<li><strong>La récompense se débloque toute seule</strong> quand le palier est atteint : café offert, remise, soin gratuit...</li>
</ol>
<p>De votre côté, un tableau de bord simple montre le nombre de clients inscrits, ceux qui reviennent et les récompenses utilisées.</p>

<h2 id="recompenses">Quelles récompenses choisir ?</h2>
<p>La règle d'or : <strong>la première récompense doit être atteignable en un ou deux mois</strong> pour un client régulier. Trop loin, le client abandonne. Quelques exemples qui marchent bien :</p>
<ul>
<li><strong>Café et coffee shop</strong> : le 10<sup>e</sup> café offert, ou une pâtisserie offerte après 8 passages.</li>
<li><strong>Barbier et coiffeur</strong> : la 6<sup>e</sup> coupe à moitié prix, ou un soin de barbe offert.</li>
<li><strong>Parapharmacie</strong> : des points pour chaque dirham dépensé, transformés en bon d'achat.</li>
<li><strong>Restaurant</strong> : un dessert ou une boisson offerte après quelques repas.</li>
<li><strong>Boutique de vêtements</strong> : une remise sur le prochain achat et un petit cadeau pour l'anniversaire.</li>
</ul>

<h2 id="erreurs">Les erreurs à éviter</h2>
<ul>
<li><strong>Des règles compliquées.</strong> Si l'équipe doit les expliquer pendant deux minutes, personne ne s'inscrit.</li>
<li><strong>Une récompense trop lointaine</strong> ou sans intérêt.</li>
<li><strong>Une équipe qui n'en parle pas.</strong> Le meilleur moment pour inscrire un client, c'est en caisse, avec une phrase simple : « Vous voulez cumuler des points ? Scannez ici. »</li>
<li><strong>Demander trop d'informations.</strong> Un prénom et un numéro suffisent. Au Maroc, les données des clients sont protégées par la loi 09-08 : expliquez à quoi elles servent et ne les utilisez que pour le programme (voir la <a href="https://www.cndp.ma/" target="_blank" rel="noopener">CNDP</a>).</li>
</ul>

<h2 id="site-google">La relier à votre site et à Google</h2>
<p>Un programme de fidélité se fait connaître. Présentez-le sur une page de votre site, ajoutez le QR code en caisse et sur vos tables, annoncez-le dans une publication de votre <a href="apparaitre-sur-google-maps-kenitra.html">fiche Google</a> et sur Instagram. Pour un café ou un restaurant, il se combine très bien avec un <a href="menu-qr-code-restaurant-maroc.html">menu QR code</a> : le client consulte la carte et cumule ses points avec le même téléphone.</p>

<h2 id="chez-amweb">Chez AMweb</h2>
<p>AMweb propose un système de fidélité digitale pour les commerces de Kénitra, Rabat, Salé et de tout le Maroc : points et récompenses automatiques, rien à installer pour vos clients, un tableau de bord pour vous. Il peut être mis en place avec votre site, par exemple pour un <a href="../creation-site-web-coffee-shop.html">coffee shop</a>, un <a href="../creation-site-web-barbier-coiffeur.html">barbier</a>, une <a href="../creation-site-web-parapharmacie.html">parapharmacie</a> ou un <a href="../creation-site-web-restaurant.html">restaurant</a>. Demandez une démo gratuite depuis notre <a href="../index.html#contact">formulaire de contact</a> ou sur WhatsApp.</p>$amw$, $amw$[["Mes clients doivent-ils installer une application ?", "Non. La carte s'ouvre dans le navigateur du téléphone après avoir scanné un QR code. C'est ce qui fait qu'ils s'inscrivent vraiment."], ["Est-ce adapté à un petit commerce ?", "Oui. Un café, un barbier ou une boutique avec quelques dizaines d'habitués en profitent autant qu'une grande enseigne : la mise en place est rapide et les règles restent simples."], ["Que deviennent les données de mes clients ?", "Elles restent à vous et ne servent qu'au programme de fidélité. Au Maroc, la loi 09-08 impose d'informer vos clients et de protéger leurs données."]]$amw$::jsonb, $amw$[{"url": "https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/8354327/programme-de-fidelisation", "label": "Programme de fidélisation, définition (OQLF)"}, {"url": "https://www.cndp.ma/", "label": "CNDP, protection des données personnelles au Maroc"}]$amw$::jsonb, $amw$carte de fidélité digitale Maroc, programme de fidélité commerce Maroc, carte fidélité café, fidéliser ses clients Kénitra, carte de fidélité sans application$amw$, true, $amw$2026-11-27$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$preparer-ramadan-site-web-fiche-google$amw$, $amw$fr$amw$, 16, $amw$Ramadan 2027 : préparer son site et sa fiche Google | AMweb$amw$, $amw$Ramadan 2027 : préparer votre site et votre fiche Google à temps$amw$, $amw$Ramadan 2027 devrait commencer vers le 8 février. Horaires Google, menu ftour, commandes, Aïd : la check-list à lancer dès décembre pour votre commerce.$amw$, $amw$Référencement local$amw$, $amw$seo$amw$, $amw$Pendant le Ramadan, les habitudes changent d'un coup : horaires, recherches, commandes. Les commerces qui ont préparé leur site et leur fiche Google quelques semaines avant récupèrent ces clients. Les autres affichent encore leurs horaires d'hiver.$amw$, $amw$<h2 id="dates">Quand commence le Ramadan 2027 ?</h2>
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
<p>Nous pouvons ajouter une page Ramadan à votre site existant ou créer votre site avant le mois sacré : un <strong>Site Vitrine</strong> à <strong>{{prix:vitrine}} MAD</strong> pour présenter votre menu et vos horaires, ou un <strong>Site E-commerce</strong> à <strong>{{prix:ecommerce}} MAD</strong> pour prendre les commandes en ligne. Voir nos pages pour les <a href="../creation-site-web-restaurant.html">restaurants</a>, les <a href="../creation-site-web-boulangerie-patisserie.html">boulangeries et pâtisseries</a>, les <a href="../creation-site-web-traiteur.html">traiteurs</a> et les <a href="../creation-site-web-boutique-vetements.html">boutiques de vêtements</a>, et notre check-list pour un <a href="site-restaurant-kenitra.html">site de restaurant</a>.</p>$amw$, $amw$[["Faut-il créer une nouvelle page Ramadan chaque année ?", "Non. Gardez la même adresse et mettez la page à jour chaque année : elle garde son ancienneté sur Google et remonte plus vite."], ["Quand faut-il changer ses horaires sur Google ?", "Dès que la date officielle est annoncée, quelques jours avant le premier jour. Pour l'Aïd, utilisez les horaires exceptionnels, puis remettez vos horaires normaux après la fête."]]$amw$::jsonb, $amw$[{"url": "https://www.timeanddate.com/holidays/morocco/ramadan-begins", "label": "Ramadan au Maroc, dates prévisionnelles (timeanddate.com)"}, {"url": "https://support.google.com/business/answer/6303076?hl=fr", "label": "Définir des horaires d'ouverture exceptionnels (aide Google)"}, {"url": "https://fr.wikipedia.org/wiki/Ramadan", "label": "Ramadan (Wikipédia)"}]$amw$::jsonb, $amw$Ramadan 2027 Maroc commerce, préparer Ramadan site web, horaires Ramadan Google, menu ftour site web, Ramadan restaurant Kénitra, marketing Ramadan Maroc$amw$, true, $amw$2026-11-27$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$carte-fidelite-digitale-maroc$amw$, $amw$en$amw$, 15, $amw$Digital loyalty card in Morocco: the guide | AMweb$amw$, $amw$Digital loyalty card: bring your customers back in Morocco$amw$, $amw$Digital loyalty cards in Morocco: how they work, which rewards to choose, the mistakes to avoid and how to connect them to your website and to Google.$amw$, $amw$Management tools$amw$, $amw$apps$amw$, $amw$A customer who comes back is often worth more than a new one. The paper stamp card does the job, but it gets lost, forgotten, and tells you nothing about your customers. The digital version fixes all three problems.$amw$, $amw$<h2 id="papier">Why the paper card is no longer enough</h2>
<p>In a café, a barber shop or a parapharmacy, the stamp card is a classic. Yet it has three flaws: customers leave it at home, lose it before the reward, and you never know who comes back or how often. A stamp is also easy to copy.</p>
<p>A <strong>digital loyalty card</strong> keeps the same idea (buy, collect, get rewarded) but everything happens on the customer's phone. They can no longer forget it, and you finally see your regulars.</p>

<h2 id="fonctionnement">How it works</h2>
<ol>
<li><strong>Customers sign up in a few seconds</strong> by scanning a QR code at the till. Nothing to install: their card opens in the phone's browser.</li>
<li><strong>With every purchase they collect points</strong> or visits, confirmed by you or your team.</li>
<li><strong>They follow their balance</strong> on their phone and see how far they are from the reward.</li>
<li><strong>The reward unlocks automatically</strong> when the threshold is reached: a free coffee, a discount, a free treatment...</li>
</ol>
<p>On your side, a simple dashboard shows how many customers signed up, who comes back and which rewards were used.</p>

<h2 id="recompenses">Which rewards to choose?</h2>
<p>The golden rule: <strong>a regular customer should reach the first reward within one or two months</strong>. If it is too far away, they give up. A few examples that work well:</p>
<ul>
<li><strong>Café and coffee shop</strong>: the 10th coffee free, or a free pastry after 8 visits.</li>
<li><strong>Barber and hairdresser</strong>: the 6th haircut at half price, or a free beard treatment.</li>
<li><strong>Parapharmacy</strong>: points for every dirham spent, turned into a voucher.</li>
<li><strong>Restaurant</strong>: a free dessert or drink after a few meals.</li>
<li><strong>Clothing store</strong>: a discount on the next purchase and a small birthday gift.</li>
</ul>

<h2 id="erreurs">Mistakes to avoid</h2>
<ul>
<li><strong>Complicated rules.</strong> If your staff needs two minutes to explain them, nobody signs up.</li>
<li><strong>A reward that is too far away</strong> or not appealing.</li>
<li><strong>A team that never mentions it.</strong> The best time to sign a customer up is at the till, with one simple sentence: "Would you like to collect points? Scan here."</li>
<li><strong>Asking for too much information.</strong> A first name and a phone number are enough. In Morocco, customer data is protected by Law 09-08: explain what it is used for and use it only for the programme (see the <a href="https://www.cndp.ma/" target="_blank" rel="noopener">CNDP</a>).</li>
</ul>

<h2 id="site-google">Connecting it to your website and to Google</h2>
<p>A loyalty programme needs to be seen. Present it on a page of your website, place the QR code at the till and on your tables, and announce it in a post on your <a href="apparaitre-sur-google-maps-kenitra.html">Google listing</a> and on Instagram. For a café or a restaurant it works very well with a <a href="menu-qr-code-restaurant-maroc.html">QR code menu</a>: customers read the menu and collect points with the same phone.</p>

<h2 id="chez-amweb">At AMweb</h2>
<p>AMweb offers a digital loyalty system for businesses in Kénitra, Rabat, Salé and across Morocco: automatic points and rewards, nothing to install for your customers, a dashboard for you. It can be set up together with your website (pages in French), for example for a <a href="../../creation-site-web-coffee-shop.html">coffee shop</a>, a <a href="../../creation-site-web-barbier-coiffeur.html">barber</a>, a <a href="../../creation-site-web-parapharmacie.html">parapharmacy</a> or a <a href="../../creation-site-web-restaurant.html">restaurant</a>. Ask for a free demo through our <a href="../index.html#contact">contact form</a> or on WhatsApp.</p>$amw$, $amw$[["Do my customers need to install an app?", "No. The card opens in the phone's browser after scanning a QR code. That is why customers actually sign up."], ["Is it suitable for a small business?", "Yes. A café, a barber or a shop with a few dozen regulars benefits as much as a large chain: it is quick to set up and the rules stay simple."], ["What happens to my customers' data?", "It stays yours and is used only for the loyalty programme. In Morocco, Law 09-08 requires you to inform your customers and protect their data."]]$amw$::jsonb, $amw$[{"url": "https://en.wikipedia.org/wiki/Loyalty_program", "label": "Loyalty program (Wikipedia)"}, {"url": "https://www.cndp.ma/", "label": "CNDP, Morocco's personal data protection authority"}]$amw$::jsonb, $amw$digital loyalty card Morocco, loyalty program small business Morocco, café loyalty card, customer retention Kénitra, loyalty card without app$amw$, true, $amw$2026-11-27$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$preparer-ramadan-site-web-fiche-google$amw$, $amw$en$amw$, 16, $amw$Ramadan 2027: prepare your website and Google listing | AMweb$amw$, $amw$Ramadan 2027: get your website and Google listing ready in time$amw$, $amw$Ramadan 2027 is expected to start around 8 February. Google hours, ftour menu, orders, Eid: the checklist to start in December for your business in Morocco.$amw$, $amw$Local SEO$amw$, $amw$seo$amw$, $amw$During Ramadan, habits change overnight: opening hours, searches, orders. Businesses that prepared their website and Google listing a few weeks ahead win these customers. The others still show their winter hours.$amw$, $amw$<h2 id="dates">When does Ramadan 2027 start?</h2>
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
<p>We can add a Ramadan page to your existing website or build your website before the holy month: a <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong> to present your menu and hours, or an <strong>E-commerce Site</strong> at <strong>{{prix:ecommerce}} MAD</strong> to take orders online. See our pages (in French) for <a href="../../creation-site-web-restaurant.html">restaurants</a>, <a href="../../creation-site-web-boulangerie-patisserie.html">bakeries and pastry shops</a>, <a href="../../creation-site-web-traiteur.html">caterers</a> and <a href="../../creation-site-web-boutique-vetements.html">clothing stores</a>, and our checklist for a <a href="site-restaurant-kenitra.html">restaurant website</a>.</p>$amw$, $amw$[["Should I create a new Ramadan page every year?", "No. Keep the same address and update the page every year: it keeps its seniority on Google and ranks faster."], ["When should I change my hours on Google?", "As soon as the official date is announced, a few days before the first day. For Eid, use special hours, then restore your normal hours after the celebration."]]$amw$::jsonb, $amw$[{"url": "https://www.timeanddate.com/holidays/morocco/ramadan-begins", "label": "Ramadan in Morocco, tentative dates (timeanddate.com)"}, {"url": "https://support.google.com/business/answer/6303076?hl=en", "label": "How to set special hours (Google help)"}, {"url": "https://en.wikipedia.org/wiki/Ramadan", "label": "Ramadan (Wikipedia)"}]$amw$::jsonb, $amw$Ramadan 2027 Morocco business, prepare Ramadan website, Ramadan opening hours Google, ftour menu website, Ramadan restaurant Kénitra, Ramadan marketing Morocco$amw$, true, $amw$2026-11-27$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$carte-fidelite-digitale-maroc$amw$, $amw$ar$amw$, 15, $amw$بطاقة الولاء الرقمية في المغرب: الدليل الكامل | AMweb$amw$, $amw$بطاقة الولاء الرقمية: اجعل زبائنك يعودون إليك في المغرب$amw$, $amw$بطاقة الولاء الرقمية في المغرب: كيف تعمل، وأي مكافآت تختار، والأخطاء التي يجب تجنبها، وكيف تربطها بموقعك وبـGoogle.$amw$, $amw$أدوات التسيير$amw$, $amw$apps$amw$, $amw$الزبون الذي يعود يساوي غالباً أكثر من زبون جديد. بطاقة الأختام الورقية تؤدي الغرض، لكنها تضيع وتُنسى ولا تخبرك بشيء عن زبائنك. النسخة الرقمية تحل هذه المشاكل الثلاث.$amw$, $amw$<h2 id="papier">لماذا لم تعد البطاقة الورقية كافية</h2>
<p>في المقهى أو صالون الحلاقة أو الصيدلية شبه الطبية، بطاقة الأختام أمر مألوف. لكن لها ثلاثة عيوب: ينساها الزبون في البيت، ويضيّعها قبل الحصول على المكافأة، ولا تعرف أنت من يعود ولا كم مرة. كما أن الختم سهل التقليد.</p>
<p><strong>بطاقة الولاء الرقمية</strong> تحافظ على المبدأ نفسه (شراء، تجميع، مكافأة) لكن كل شيء يتم على هاتف الزبون. لا يمكنه نسيانها، وأنت ترى أخيراً زبائنك الأوفياء.</p>

<h2 id="fonctionnement">كيف تعمل</h2>
<ol>
<li><strong>يسجّل الزبون في ثوانٍ</strong> بمسح رمز QR موضوع عند الصندوق. لا شيء للتثبيت: تُفتح بطاقته في متصفح هاتفه.</li>
<li><strong>مع كل عملية شراء يجمع نقاطاً</strong> أو زيارات، تؤكدها أنت أو فريقك.</li>
<li><strong>يتابع رصيده</strong> على هاتفه ويرى كم بقي له قبل المكافأة.</li>
<li><strong>تُفتح المكافأة تلقائياً</strong> عند بلوغ العتبة: قهوة مجانية، تخفيض، علاج مجاني...</li>
</ol>
<p>من جهتك، تعرض لوحة تحكم بسيطة عدد الزبائن المسجلين، ومن يعود، والمكافآت المستعملة.</p>

<h2 id="recompenses">أي مكافآت تختار؟</h2>
<p>القاعدة الذهبية: <strong>يجب أن يصل الزبون الدائم إلى أول مكافأة خلال شهر أو شهرين</strong>. إذا كانت بعيدة جداً يتخلى عنها. بعض الأمثلة الناجحة:</p>
<ul>
<li><strong>المقهى</strong>: القهوة العاشرة مجاناً، أو حلوى مجانية بعد 8 زيارات.</li>
<li><strong>الحلاق</strong>: الحلاقة السادسة بنصف الثمن، أو عناية مجانية باللحية.</li>
<li><strong>الصيدلية شبه الطبية</strong>: نقاط عن كل درهم يُنفق، تتحول إلى قسيمة شراء.</li>
<li><strong>المطعم</strong>: حلوى أو مشروب مجاني بعد بضع وجبات.</li>
<li><strong>متجر الملابس</strong>: تخفيض على الشراء القادم وهدية صغيرة في عيد الميلاد.</li>
</ul>

<h2 id="erreurs">الأخطاء التي يجب تجنبها</h2>
<ul>
<li><strong>قواعد معقدة.</strong> إذا احتاج فريقك دقيقتين لشرحها، فلن يسجّل أحد.</li>
<li><strong>مكافأة بعيدة جداً</strong> أو غير مغرية.</li>
<li><strong>فريق لا يتحدث عنها.</strong> أفضل لحظة لتسجيل الزبون هي عند الصندوق، بجملة بسيطة: «هل تريد جمع النقاط؟ امسح هنا.»</li>
<li><strong>طلب معلومات كثيرة.</strong> الاسم الشخصي ورقم الهاتف يكفيان. في المغرب، معطيات الزبائن محمية بالقانون 09-08: اشرح الغرض منها ولا تستعملها إلا للبرنامج (انظر <a href="https://www.cndp.ma/" target="_blank" rel="noopener">اللجنة الوطنية لمراقبة حماية المعطيات ذات الطابع الشخصي</a>).</li>
</ul>

<h2 id="site-google">ربطها بموقعك وبـGoogle</h2>
<p>برنامج الولاء يحتاج إلى أن يُرى. قدّمه في صفحة من موقعك، وضع رمز QR عند الصندوق وعلى الطاولات، وأعلن عنه في منشور على <a href="apparaitre-sur-google-maps-kenitra.html">بطاقتك على Google</a> وعلى Instagram. بالنسبة للمقهى أو المطعم، يتكامل جيداً مع <a href="menu-qr-code-restaurant-maroc.html">قائمة الطعام برمز QR</a>: يطّلع الزبون على القائمة ويجمع نقاطه بالهاتف نفسه.</p>

<h2 id="chez-amweb">لدى AMweb</h2>
<p>تقدم AMweb نظام ولاء رقمي للمحلات في القنيطرة والرباط وسلا وكل المغرب: نقاط ومكافآت تلقائية، لا شيء للتثبيت بالنسبة لزبائنك، ولوحة تحكم لك. يمكن إعداده مع موقعك (صفحات بالفرنسية)، مثلاً لـ<a href="../../creation-site-web-coffee-shop.html">مقهى</a> أو <a href="../../creation-site-web-barbier-coiffeur.html">حلاق</a> أو <a href="../../creation-site-web-parapharmacie.html">صيدلية شبه طبية</a> أو <a href="../../creation-site-web-restaurant.html">مطعم</a>. اطلب عرضاً تجريبياً مجانياً عبر <a href="../index.html#contact">استمارة الاتصال</a> أو على واتساب.</p>$amw$, $amw$[["هل يجب على زبائني تثبيت تطبيق؟", "لا. تُفتح البطاقة في متصفح الهاتف بعد مسح رمز QR. وهذا ما يجعلهم يسجّلون فعلاً."], ["هل يناسب محلاً صغيراً؟", "نعم. المقهى أو الحلاق أو المتجر الذي له بضع عشرات من الزبائن الدائمين يستفيد بقدر سلسلة كبيرة: الإعداد سريع والقواعد تبقى بسيطة."], ["ماذا يحدث لمعطيات زبائني؟", "تبقى ملكاً لك ولا تُستعمل إلا لبرنامج الولاء. في المغرب، يفرض القانون 09-08 إخبار زبائنك وحماية معطياتهم."]]$amw$::jsonb, $amw$[{"url": "https://ar.wikipedia.org/wiki/%D8%A8%D8%B1%D9%86%D8%A7%D9%85%D8%AC_%D8%A7%D9%84%D9%88%D9%84%D8%A7%D8%A1", "label": "برنامج الولاء (ويكيبيديا)"}, {"url": "https://www.cndp.ma/", "label": "اللجنة الوطنية لمراقبة حماية المعطيات ذات الطابع الشخصي"}]$amw$::jsonb, $amw$بطاقة الولاء الرقمية المغرب, برنامج الولاء للمحلات, بطاقة ولاء مقهى, الحفاظ على الزبائن القنيطرة, بطاقة ولاء بدون تطبيق$amw$, true, $amw$2026-11-27$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$preparer-ramadan-site-web-fiche-google$amw$, $amw$ar$amw$, 16, $amw$رمضان 2027: جهّز موقعك وبطاقتك على Google | AMweb$amw$, $amw$رمضان 2027: جهّز موقعك وبطاقتك على Google في الوقت المناسب$amw$, $amw$يُتوقع أن يبدأ رمضان 2027 حوالي 8 فبراير. أوقات Google، قائمة الفطور، الطلبات، العيد: قائمة التحقق التي تبدأ من دجنبر لمحلك في المغرب.$amw$, $amw$الظهور المحلي$amw$, $amw$seo$amw$, $amw$في رمضان تتغير العادات دفعة واحدة: أوقات العمل، عمليات البحث، الطلبات. المحلات التي جهّزت موقعها وبطاقتها على Google قبل أسابيع تكسب هؤلاء الزبائن. أما الآخرون فما زالوا يعرضون أوقات الشتاء.$amw$, $amw$<h2 id="dates">متى يبدأ رمضان 2027؟</h2>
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
<p>يمكننا إضافة صفحة رمضان إلى موقعك الحالي أو إنشاء موقعك قبل الشهر الفضيل: <strong>موقع تعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong> لعرض قائمتك وأوقاتك، أو <strong>متجر إلكتروني</strong> بسعر <strong>{{prix:ecommerce}} درهم</strong> لاستقبال الطلبات عبر الإنترنت. اطلع على صفحاتنا (بالفرنسية) الخاصة بـ<a href="../../creation-site-web-restaurant.html">المطاعم</a> و<a href="../../creation-site-web-boulangerie-patisserie.html">المخابز ومحلات الحلويات</a> و<a href="../../creation-site-web-traiteur.html">الممونين</a> و<a href="../../creation-site-web-boutique-vetements.html">متاجر الملابس</a>، وعلى قائمة التحقق الخاصة بـ<a href="site-restaurant-kenitra.html">موقع المطعم</a>.</p>$amw$, $amw$[["هل يجب إنشاء صفحة رمضان جديدة كل سنة؟", "لا. احتفظ بالعنوان نفسه وحدّث الصفحة كل سنة: تحافظ على أقدميتها في Google وتصعد أسرع."], ["متى يجب تغيير الأوقات على Google؟", "فور إعلان التاريخ الرسمي، قبل اليوم الأول ببضعة أيام. وللعيد استعمل الأوقات الاستثنائية، ثم أعد أوقاتك العادية بعد العيد."]]$amw$::jsonb, $amw$[{"url": "https://www.timeanddate.com/holidays/morocco/ramadan-begins", "label": "رمضان في المغرب، تواريخ تقديرية (timeanddate.com)"}, {"url": "https://support.google.com/business/answer/6303076?hl=ar", "label": "تحديد أوقات العمل الاستثنائية (مساعدة Google)"}, {"url": "https://ar.wikipedia.org/wiki/%D8%B1%D9%85%D8%B6%D8%A7%D9%86", "label": "رمضان (ويكيبيديا)"}]$amw$::jsonb, $amw$رمضان 2027 المغرب المحلات, تجهيز الموقع لرمضان, أوقات رمضان Google, قائمة الفطور موقع, مطعم رمضان القنيطرة, التسويق في رمضان المغرب$amw$, true, $amw$2026-11-27$amw$) on conflict (slug, lang) do nothing;
