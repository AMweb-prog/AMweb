-- AMweb: English and Arabic versions of 8 Conseils articles (2026-11-22).
-- Run once in Supabase > SQL Editor, then click "Publier" in the admin to rebuild the site.
-- Existing rows are kept (ON CONFLICT DO NOTHING).

insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-site-e-commerce-maroc$amw$, $amw$en$amw$, 7, $amw$E-commerce website price in Morocco in 2026 | AMweb$amw$, $amw$E-commerce website price in Morocco in 2026: what you really pay for$amw$, $amw$How much does an online store cost in Morocco in 2026? What drives the price, the costs to plan after launch, and our price of {{prix:ecommerce}} MAD.$amw$, $amw$Price and budget$amw$, $amw$web$amw$, $amw$An online store has no single price: it all depends on what it has to handle. Here are the items that change a quote, the costs that come after launch, and how to compare two offers without getting it wrong.$amw$, $amw$<h2 id="ce-qui-est-inclus">What an e-commerce website must include</h2>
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
<p>At AMweb, the <strong>E-commerce Site</strong> costs <strong>{{prix:ecommerce}} MAD</strong>, with catalog, cart, integrated payment, dashboard and advanced SEO. The same price applies in Kénitra, Rabat, Salé and everywhere in Morocco, with payment in installments.</p>
<div class="prose-prices">
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>E-commerce Site</span><strong>{{prix:ecommerce}} MAD</strong><small>Complete store, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Site</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>
<p>Do you run a specific type of business? See our pages (in French) for <a href="../../creation-site-web-boutique-vetements.html">clothing stores</a>, <a href="../../creation-site-web-parapharmacie.html">parapharmacies</a> and <a href="../../creation-site-web-animalerie.html">pet stores</a>.</p>

<h2 id="comparer">How to compare two quotes</h2>
<p>Put the quotes side by side and check, line by line: the number of products included, the payment methods, training on the dashboard, the hosting period included, the price of the second year and who owns the domain name. The cheapest offer at the start often becomes the most expensive if every change is billed separately.</p>$amw$, $amw$[["How much does an e-commerce website cost in Morocco?", "At AMweb, the E-commerce Site costs {{prix:ecommerce}} MAD, with catalog, cart, integrated payment and dashboard. Quotes on the market vary a lot depending on the number of products, the payment methods and the design."], ["Can you launch a store with cash on delivery only?", "Yes, it is actually the most used payment method in Morocco. Card payment can be added later, once the contract with your bank is signed."], ["How long does it take to build an online store?", "Usually a few weeks, depending on the number of products and how quickly the photos and texts are received."]]$amw$::jsonb, $amw$[{"url": "https://en.wikipedia.org/wiki/E-commerce", "label": "E-commerce (Wikipedia)"}, {"url": "https://www.cmi.co.ma/", "label": "CMI, Centre Monétique Interbancaire"}]$amw$::jsonb, $amw$e-commerce website price Morocco, online store price Morocco, e-commerce website cost Rabat, e-commerce website Kénitra, how much does an online store cost$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$site-restaurant-kenitra$amw$, $amw$en$amw$, 8, $amw$Restaurant website in Kénitra: what you need in 2026 | AMweb$amw$, $amw$Restaurant website in Kénitra: what you need in 2026$amw$, $amw$Readable menu, correct opening hours, booking, Google Maps: the checklist for a restaurant website in Kénitra that really fills tables.$amw$, $amw$Trades$amw$, $amw$build$amw$, $amw$In Kénitra, a hungry customer picks a restaurant in a few seconds, on their phone. Here is what your website must show them so they come to you rather than to the place next door.$amw$, $amw$<h2 id="comment-on-cherche">How customers look for a restaurant</h2>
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
<p>For most restaurants, a <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong> is enough: menu, booking, hours and local SEO. If you want to take orders online without a commission on each order, the <strong>E-commerce Site</strong> at <strong>{{prix:ecommerce}} MAD</strong> is the logical next step. All the details are on our page (in French) about <a href="../../creation-site-web-restaurant.html">restaurant website design</a>.</p>$amw$, $amw$[["Do you need a website if the restaurant is already on Instagram?", "Instagram shows the atmosphere, but many customers search on Google first. The website and the Google listing make you visible for those searches, and your menu there is always up to date."], ["Can you edit the menu yourself?", "Yes. The menu is edited from a simple dashboard, and the QR code at the tables always shows the latest version."]]$amw$::jsonb, $amw$[{"url": "https://www.google.com/business/", "label": "Google Business Profile"}, {"url": "https://pagespeed.web.dev/", "label": "Google PageSpeed Insights"}]$amw$::jsonb, $amw$restaurant website Kénitra, restaurant web design Kénitra, online menu Kénitra, restaurant Kénitra Google Maps, create restaurant website$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-site-vitrine-rabat$amw$, $amw$en$amw$, 9, $amw$Showcase website price in Rabat in 2026 | AMweb$amw$, $amw$Showcase website price in Rabat in 2026$amw$, $amw$How much does a showcase website cost for a business in Rabat? What is included, what raises the price, and our price of {{prix:vitrine}} MAD.$amw$, $amw$Price and budget$amw$, $amw$about$amw$, $amw$Firm, service company, school, shop: in Rabat, most businesses start with a showcase website. Here is what that price covers, what changes it, and how to avoid paying twice.$amw$, $amw$<h2 id="definition">What a showcase website is</h2>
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
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>E-commerce Site</span><strong>{{prix:ecommerce}} MAD</strong><small>Complete store, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Site</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>
<p>We work with you by video call, by phone or in person. To learn more about how we work in the capital, see our page (in French) on <a href="../../creation-site-web-rabat.html">website design in Rabat</a>.</p>

<h2 id="eviter">How to avoid paying twice</h2>
<p>Always ask, in writing: who owns the domain name, what the second year costs, whether you can edit your texts yourself, and what is planned for SEO. A cheap showcase website that cannot evolve often ends up being rebuilt from scratch.</p>$amw$, $amw$[["How much does a showcase website cost in Rabat?", "At AMweb, the Showcase Site costs {{prix:vitrine}} MAD with 3 custom pages, basic SEO and one year of hosting. The price goes up if you add languages, pages or features such as appointment booking."], ["Do you need to be in Rabat to work with AMweb?", "No. We are in Kénitra and work with Rabat businesses by video call, by phone or in person, at the same prices."]]$amw$::jsonb, $amw$[{"url": "https://developers.google.com/search/docs/fundamentals/seo-starter-guide", "label": "Google Search Central, SEO starter guide"}, {"url": "https://www.cndp.ma/", "label": "CNDP, personal data protection"}]$amw$::jsonb, $amw$showcase website price Rabat, website design Rabat price, website cost Rabat, business website Rabat price, showcase website quote Rabat$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-application-mobile-maroc$amw$, $amw$en$amw$, 10, $amw$How much does a mobile app cost in Morocco? | AMweb$amw$, $amw$How much does a mobile app cost in Morocco?$amw$, $amw$Web app, installable app or native app: what drives the price of an app in Morocco, app store fees, and how to start without overspending.$amw$, $amw$Price and budget$amw$, $amw$apps$amw$, $amw$"How much does an app cost?" The question comes up often, and the answer depends mostly on the type of app you really need. In many cases, a well-built web app is enough, for a much more reasonable budget.$amw$, $amw$<h2 id="trois-types">The three types of apps</h2>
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
<p>Custom apps and CRMs are part of our <strong>Premium Site</strong>, from <strong>{{prix:premium}} MAD</strong>. The exact price is set during a meeting, after we list the screens and features together.</p>
<div class="prose-prices">
  <a href="../offres.html#vitrine"><span>Showcase Site</span><strong>{{prix:vitrine}} MAD</strong><small>3 custom pages, basic SEO, 1 year of hosting included</small></a>
  <a href="../offres.html#ecommerce"><span>E-commerce Site</span><strong>{{prix:ecommerce}} MAD</strong><small>Complete store, integrated payment, dashboard</small></a>
  <a href="../offres.html#premium"><span>Premium Site</span><strong>from {{prix:premium}} MAD</strong><small>App, CRM, advanced SEO, price set during a meeting</small></a>
</div>$amw$, $amw$[["Can a web app replace a mobile app?", "In many cases, yes: client area, order taking, case tracking, internal tools. It opens on every phone without a download. A native app is mainly justified if you need advanced phone features."], ["How much does an app cost at AMweb?", "Apps are part of the Premium Site, from {{prix:premium}} MAD. The exact price depends on the screens and features, and is set during a meeting."]]$amw$::jsonb, $amw$[{"url": "https://en.wikipedia.org/wiki/Progressive_web_app", "label": "Progressive web app (Wikipedia)"}, {"url": "https://en.wikipedia.org/wiki/Mobile_app", "label": "Mobile app (Wikipedia)"}]$amw$::jsonb, $amw$mobile app price Morocco, app development cost Morocco, create an app Morocco, custom app Morocco price, web app Morocco$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-referencement-seo-maroc$amw$, $amw$en$amw$, 11, $amw$SEO prices in Morocco: what you pay for | AMweb$amw$, $amw$SEO prices in Morocco: what you really pay for$amw$, $amw$Audit, optimization, content, Google listing: what an SEO service in Morocco covers, how it is billed, and the promises to run away from.$amw$, $amw$Local SEO$amw$, $amw$seo$amw$, $amw$Search engine optimization is often sold as a black box. Yet a serious SEO service breaks down into concrete tasks you can check. Here they are, and how they are billed.$amw$, $amw$<h2 id="ce-que-c-est">What SEO covers</h2>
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
<p>Basic SEO is included in the <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong>, and advanced SEO in the <strong>E-commerce Site</strong> and the <strong>Premium Site</strong>. For an existing website, start with our <a href="../index.html#audit">free audit in 48 hours</a>: it shows what is costing you visitors, before you spend anything.</p>$amw$, $amw$[["Is SEO included when a website is built?", "Basic SEO should always be: structure, titles, descriptions, speed and submission to Google. At AMweb, it is included in every package, and advanced SEO in the E-commerce Site and the Premium Site."], ["How long does it take to see SEO results?", "The first effects often appear after a few weeks, and solid results build up over several months, depending on the competition and the quality of the content."]]$amw$::jsonb, $amw$[{"url": "https://developers.google.com/search/docs/fundamentals/seo-starter-guide", "label": "Google Search Central, SEO starter guide"}, {"url": "https://en.wikipedia.org/wiki/Search_engine_optimization", "label": "Search engine optimization (Wikipedia)"}]$amw$::jsonb, $amw$SEO price Morocco, SEO cost Morocco, SEO Kénitra price, Google ranking Rabat price, SEO agency Morocco price$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$paiement-en-ligne-site-maroc$amw$, $amw$en$amw$, 12, $amw$Online payment on your website in Morocco: CMI, card, delivery$amw$, $amw$Online payment on your website in Morocco: CMI, card or cash on delivery?$amw$, $amw$Accepting bank cards on your website in Morocco: the role of the CMI, steps with your bank, required pages, and where cash on delivery fits in.$amw$, $amw$E-commerce$amw$, $amw$apps$amw$, $amw$Selling online in Morocco quickly raises the question of payment. Bank card, cash on delivery or both? Here is how card payment works, the steps to plan and our advice to get started.$amw$, $amw$<h2 id="deux-modes">The two main payment methods</h2>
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
<p>Launch your store with cash on delivery while your bank request moves forward, then add card payment. Our <strong>E-commerce Site</strong> at <strong>{{prix:ecommerce}} MAD</strong> is ready for both methods. See also the <a href="prix-site-e-commerce-maroc.html">price of an e-commerce website in Morocco</a>.</p>$amw$, $amw$[["Can you accept bank cards on your website in Morocco?", "Yes, with an online payment acceptance contract signed with your bank, which goes through the CMI. Your website must be secure (HTTPS) and display its terms of sale."], ["Do you need a company to accept card payments?", "Generally, yes: the bank asks for a registered company and a business account. Check with your bank for the exact documents."], ["Is cash on delivery enough to get started?", "Yes. It is the most used method in Morocco, and it lets you launch the store while the card payment request moves forward."]]$amw$::jsonb, $amw$[{"url": "https://www.cmi.co.ma/", "label": "CMI, Centre Monétique Interbancaire"}, {"url": "https://www.cndp.ma/", "label": "CNDP, personal data protection"}]$amw$::jsonb, $amw$online payment Morocco website, CMI website payment, accept bank card website Morocco, cash on delivery Morocco, payment gateway Morocco$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$site-web-ou-instagram-maroc$amw$, $amw$en$amw$, 13, $amw$Website or Instagram: which to choose to sell in Morocco? | AMweb$amw$, $amw$Website or Instagram page: which to choose to sell in Morocco?$amw$, $amw$Instagram attracts, the website convinces and sells. Strengths and limits of each, the risks to know, and the right way to use them together.$amw$, $amw$Choosing a website$amw$, $amw$marketing$amw$, $amw$Many Moroccan shops started on Instagram, and it works. So why a website? Because the two do not do the same job. Here is how to choose, or rather how to make them work together.$amw$, $amw$<h2 id="instagram">What Instagram does very well</h2>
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
<p>If you already sell well on Instagram, an <strong>E-commerce Site</strong> at <strong>{{prix:ecommerce}} MAD</strong> will save you time from the first month. If you mainly want to be found and contacted, a <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong> is enough. See also our page (in French) for <a href="../../creation-site-web-boutique-vetements.html">clothing stores</a> and our comparison <a href="site-vitrine-ou-e-commerce.html">showcase website or online store</a>.</p>$amw$, $amw$[["Can you sell only on Instagram in Morocco?", "Yes, many shops do. But every sale takes messages, reach depends on the platform and Google rarely finds you. A website complements Instagram and takes orders for you."], ["Can my website show my Instagram posts?", "Yes, and your posts can link to the product pages on the website, ready to order."]]$amw$::jsonb, $amw$[{"url": "https://en.wikipedia.org/wiki/E-commerce", "label": "E-commerce (Wikipedia)"}, {"url": "https://datareportal.com/reports/digital-2026-morocco", "label": "DataReportal, Digital 2026: Morocco"}]$amw$::jsonb, $amw$website or Instagram, sell on Instagram Morocco, Instagram or online store, do I need a website Morocco, Instagram shop Morocco$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$menu-qr-code-restaurant-maroc$amw$, $amw$en$amw$, 14, $amw$QR code menu for restaurants and cafés in Morocco | AMweb$amw$, $amw$QR code menu for restaurants and cafés in Morocco: how to do it right$amw$, $amw$QR code menus in Morocco: how they work, PDF menu or web menu, mistakes to avoid, and how to connect it to your website and to Google.$amw$, $amw$Trades$amw$, $amw$build$amw$, $amw$The QR code menu has become standard in cafés and restaurants. But between a QR code that opens an unreadable PDF and a real digital menu, the difference is huge. Here is how to do it right.$amw$, $amw$<h2 id="principe">How it works</h2>
<p>A <a href="https://en.wikipedia.org/wiki/QR_code" target="_blank" rel="noopener">QR code</a> placed on the table leads to your menu. The customer scans it with their phone camera and reads the menu, without an app. For you, it means fewer paper menus to reprint every time a price changes.</p>

<h2 id="pdf-ou-web">PDF menu or web menu?</h2>
<ul>
<li><strong>A PDF menu</strong> is easy to set up, but it forces people to zoom, loads slowly and has to be redone with every change.</li>
<li><strong>A web menu</strong> is a real page, readable on every phone, with categories, photos and prices. You edit it in seconds, and the same menu works on your website and on Google.</li>
</ul>
<p>The web menu is almost always the best choice: it is the same menu for your customers in the dining room and for those looking for you online.</p>

<h2 id="bonnes-pratiques">Best practices</h2>
<ol>
<li><strong>A permanent QR code</strong> that points to an address on your website: you change the menu, not the QR code.</li>
<li><strong>Clear categories</strong>: breakfast, hot drinks, juices, dishes, desserts.</li>
<li><strong>Prices always up to date</strong>, and unavailable dishes hidden.</li>
<li><strong>Real photos</strong> of your best-selling items.</li>
<li><strong>French and Arabic</strong>, and English if you welcome tourists.</li>
<li><strong>A backup paper menu</strong> for customers who prefer it.</li>
</ol>

<h2 id="erreurs">Common mistakes</h2>
<ul>
<li>A QR code made with a free service that expires or shows ads.</li>
<li>A QR code that is too small, damaged or poorly lit on the table.</li>
<li>A menu that does not work without a good connection: the Wi-Fi must be easy to access.</li>
</ul>

<h2 id="site-et-google">Connecting it to your website and to Google</h2>
<p>A web menu hosted on your own website also works for your SEO: Google understands what you serve and shows you for "breakfast Kénitra" or "brunch Rabat". Add the menu link to your <a href="apparaitre-sur-google-maps-kenitra.html">Google listing</a> and to your Instagram bio.</p>

<h2 id="chez-amweb">At AMweb</h2>
<p>The online menu and its QR code are included in our websites (pages in French) for <a href="../../creation-site-web-restaurant.html">restaurants</a> and <a href="../../creation-site-web-coffee-shop.html">coffee shops</a>, starting with the <strong>Showcase Site</strong> at <strong>{{prix:vitrine}} MAD</strong>. You edit your dishes and prices yourself. See also our checklist for a <a href="site-restaurant-kenitra.html">restaurant website in Kénitra</a>.</p>$amw$, $amw$[["Do you have to redo the QR code when the menu changes?", "No, if the QR code points to a page on your website: you edit the menu, the QR code stays the same."], ["Does a QR code menu help you get found on Google?", "Yes, if it is a web menu on your own website. Google reads your dishes and prices, which helps with local searches."]]$amw$::jsonb, $amw$[{"url": "https://en.wikipedia.org/wiki/QR_code", "label": "QR code (Wikipedia)"}, {"url": "https://www.google.com/business/", "label": "Google Business Profile"}]$amw$::jsonb, $amw$QR code menu Morocco, restaurant QR code menu, digital menu café Morocco, create QR code menu, QR code menu Kénitra$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-site-e-commerce-maroc$amw$, $amw$ar$amw$, 7, $amw$سعر المتجر الإلكتروني في المغرب سنة 2026 | AMweb$amw$, $amw$سعر المتجر الإلكتروني في المغرب سنة 2026: ما الذي تدفع مقابله فعلاً$amw$, $amw$كم يكلف متجر إلكتروني في المغرب سنة 2026؟ ما الذي يحدد السعر، والمصاريف التي يجب توقعها بعد الإطلاق، وسعرنا {{prix:ecommerce}} درهم.$amw$, $amw$السعر والميزانية$amw$, $amw$web$amw$, $amw$ليس للمتجر الإلكتروني سعر واحد: كل شيء يتوقف على ما يجب أن يديره. إليك العناصر التي تغيّر عرض السعر، والمصاريف التي تأتي بعد الإطلاق، وطريقة المقارنة بين عرضين دون خطأ.$amw$, $amw$<h2 id="ce-qui-est-inclus">ما يجب أن يتضمنه المتجر الإلكتروني</h2>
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
<p>في AMweb، سعر <strong>المتجر الإلكتروني</strong> هو <strong>{{prix:ecommerce}} درهم</strong>، مع الكتالوج والسلة والأداء المدمج ولوحة التحكم وتحسين متقدم لمحركات البحث. السعر نفسه في القنيطرة والرباط وسلا وفي كل المغرب، مع تسهيلات في الأداء.</p>
<div class="prose-prices">
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>متجر إلكتروني</span><strong>{{prix:ecommerce}} MAD</strong><small>متجر متكامل، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>موقع بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>
<p>لديك نشاط محدد؟ اطلع على صفحاتنا (بالفرنسية) الخاصة بـ<a href="../../creation-site-web-boutique-vetements.html">محلات الملابس</a> و<a href="../../creation-site-web-parapharmacie.html">الصيدليات شبه الطبية</a> و<a href="../../creation-site-web-animalerie.html">متاجر الحيوانات الأليفة</a>.</p>

<h2 id="comparer">كيف تقارن بين عرضَي سعر</h2>
<p>ضع العرضين جنباً إلى جنب وتحقق، سطراً بسطر: عدد المنتجات المدمجة، طرق الأداء، التكوين على لوحة التحكم، مدة الاستضافة المشمولة، سعر السنة الثانية، ومن يملك اسم النطاق. العرض الأرخص في البداية يصبح غالباً الأغلى إذا كان كل تعديل يُؤدّى عنه على حدة.</p>$amw$, $amw$[["كم يكلف متجر إلكتروني في المغرب؟", "في AMweb، سعر المتجر الإلكتروني هو {{prix:ecommerce}} درهم، مع الكتالوج والسلة والأداء المدمج ولوحة التحكم. تختلف عروض السوق كثيراً حسب عدد المنتجات وطرق الأداء والتصميم."], ["هل يمكن إطلاق متجر بالدفع عند الاستلام فقط؟", "نعم، بل هو الطريقة الأكثر استعمالاً في المغرب. يمكن إضافة الأداء بالبطاقة لاحقاً، بعد توقيع العقد مع بنكك."], ["كم من الوقت يلزم لإنشاء متجر إلكتروني؟", "عادة بضعة أسابيع، حسب عدد المنتجات وسرعة التوصل بالصور والنصوص."]]$amw$::jsonb, $amw$[{"url": "https://ar.wikipedia.org/wiki/%D8%AA%D8%AC%D8%A7%D8%B1%D8%A9_%D8%A5%D9%84%D9%83%D8%AA%D8%B1%D9%88%D9%86%D9%8A%D8%A9", "label": "تجارة إلكترونية (ويكيبيديا)"}, {"url": "https://www.cmi.co.ma/", "label": "CMI، المركز النقدي بين البنوك"}]$amw$::jsonb, $amw$سعر متجر إلكتروني المغرب, سعر موقع تجارة إلكترونية المغرب, تكلفة متجر إلكتروني الرباط, متجر إلكتروني القنيطرة, كم يكلف متجر إلكتروني$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$site-restaurant-kenitra$amw$, $amw$ar$amw$, 8, $amw$موقع مطعم في القنيطرة: ما تحتاجه سنة 2026 | AMweb$amw$, $amw$موقع مطعم في القنيطرة: ما تحتاجه سنة 2026$amw$, $amw$قائمة طعام واضحة، أوقات عمل صحيحة، حجز، خرائط Google: قائمة التحقق لموقع مطعم في القنيطرة يملأ الطاولات فعلاً.$amw$, $amw$المهن$amw$, $amw$build$amw$, $amw$في القنيطرة، يختار الزبون الجائع مطعمه في ثوانٍ، من هاتفه. إليك ما يجب أن يُظهره له موقعك ليأتي إليك بدل المطعم المجاور.$amw$, $amw$<h2 id="comment-on-cherche">كيف يبحث الزبائن عن مطعم</h2>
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
<p>بالنسبة لأغلب المطاعم، يكفي <strong>موقع تعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong>: قائمة الطعام، الحجز، أوقات العمل والظهور المحلي. وإذا أردت استقبال الطلبات عبر الإنترنت دون عمولة على كل طلب، فـ<strong>المتجر الإلكتروني</strong> بسعر <strong>{{prix:ecommerce}} درهم</strong> هو الخطوة المنطقية التالية. كل التفاصيل في صفحتنا (بالفرنسية) حول <a href="../../creation-site-web-restaurant.html">تصميم مواقع المطاعم</a>.</p>$amw$, $amw$[["هل يحتاج المطعم إلى موقع إذا كان موجوداً على Instagram؟", "يُظهر Instagram الأجواء، لكن كثيراً من الزبائن يبحثون أولاً على Google. الموقع وبطاقة Google يجعلانك مرئياً في هذه العمليات، وقائمتك فيهما محيّنة دائماً."], ["هل يمكن تعديل قائمة الطعام بنفسك؟", "نعم. تُعدَّل القائمة من فضاء بسيط، ويعرض رمز QR على الطاولات دائماً آخر نسخة."]]$amw$::jsonb, $amw$[{"url": "https://www.google.com/intl/ar/business/", "label": "Google Business Profile"}, {"url": "https://pagespeed.web.dev/", "label": "Google PageSpeed Insights"}]$amw$::jsonb, $amw$موقع مطعم القنيطرة, تصميم موقع مطعم القنيطرة, قائمة طعام إلكترونية القنيطرة, مطعم القنيطرة خرائط Google, إنشاء موقع مطعم$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-site-vitrine-rabat$amw$, $amw$ar$amw$, 9, $amw$سعر الموقع التعريفي في الرباط سنة 2026 | AMweb$amw$, $amw$سعر الموقع التعريفي في الرباط سنة 2026$amw$, $amw$كم يكلف موقع تعريفي لشركة في الرباط؟ ما الذي يشمله السعر، وما الذي يرفعه، وسعرنا {{prix:vitrine}} درهم.$amw$, $amw$السعر والميزانية$amw$, $amw$about$amw$, $amw$مكتب، شركة خدمات، مدرسة، محل تجاري: في الرباط، تبدأ أغلب الشركات بموقع تعريفي. إليك ما يغطيه هذا السعر، وما الذي يغيّره، وكيف تتجنب الأداء مرتين.$amw$, $amw$<h2 id="definition">ما هو الموقع التعريفي</h2>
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
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>متجر إلكتروني</span><strong>{{prix:ecommerce}} MAD</strong><small>متجر متكامل، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>موقع بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>
<p>نعمل معك عبر مكالمة فيديو أو بالهاتف أو في موعد. لمعرفة المزيد عن طريقة عملنا في العاصمة، اطلع على صفحتنا (بالفرنسية) حول <a href="../../creation-site-web-rabat.html">إنشاء المواقع في الرباط</a>.</p>

<h2 id="eviter">كيف تتجنب الأداء مرتين</h2>
<p>اسأل دائماً، كتابةً: لمن يعود اسم النطاق، كم تكلف السنة الثانية، هل يمكنك تعديل نصوصك بنفسك، وما الذي يتضمنه العرض بخصوص الظهور على Google. موقع تعريفي رخيص لكن يستحيل تطويره ينتهي غالباً بإعادة إنجازه بالكامل.</p>$amw$, $amw$[["كم يكلف موقع تعريفي في الرباط؟", "في AMweb، سعر الموقع التعريفي هو {{prix:vitrine}} درهم مع 3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث واستضافة سنة. يرتفع السعر إذا أضفت لغات أو صفحات أو وظائف مثل حجز المواعيد."], ["هل يجب أن تكون في الرباط للعمل مع AMweb؟", "لا. نحن في القنيطرة ونعمل مع شركات الرباط عبر مكالمة فيديو أو بالهاتف أو في موعد، بالأسعار نفسها."]]$amw$::jsonb, $amw$[{"url": "https://developers.google.com/search/docs/fundamentals/seo-starter-guide?hl=ar", "label": "Google Search Central، دليل بدء تحسين محركات البحث"}, {"url": "https://www.cndp.ma/", "label": "CNDP، حماية المعطيات الشخصية"}]$amw$::jsonb, $amw$سعر موقع تعريفي الرباط, إنشاء موقع تعريفي الرباط, سعر موقع إلكتروني الرباط, موقع شركة الرباط سعر, عرض سعر موقع تعريفي الرباط$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-application-mobile-maroc$amw$, $amw$ar$amw$, 10, $amw$كم يكلف تطبيق للهاتف في المغرب؟ | AMweb$amw$, $amw$كم يكلف تطبيق للهاتف في المغرب؟$amw$, $amw$تطبيق ويب، تطبيق قابل للتثبيت أو تطبيق أصلي: ما الذي يحدد سعر التطبيق في المغرب، رسوم المتاجر، وكيف تبدأ دون إنفاق كبير.$amw$, $amw$السعر والميزانية$amw$, $amw$apps$amw$, $amw$«كم يكلف التطبيق؟» سؤال يتكرر كثيراً، والجواب يتوقف أساساً على نوع التطبيق الذي تحتاجه فعلاً. في حالات كثيرة، يكفي تطبيق ويب متقن، بميزانية أكثر معقولية.$amw$, $amw$<h2 id="trois-types">الأنواع الثلاثة للتطبيقات</h2>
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
<p>التطبيقات وأنظمة CRM حسب الطلب جزء من <strong>الموقع البريميوم</strong>، ابتداءً من <strong>{{prix:premium}} درهم</strong>. يُحدَّد السعر الدقيق في موعد، بعد أن نحصي معاً الشاشات والوظائف.</p>
<div class="prose-prices">
  <a href="../offres.html#vitrine"><span>موقع تعريفي</span><strong>{{prix:vitrine}} MAD</strong><small>3 صفحات حسب الطلب، تحسين أساسي لمحركات البحث، استضافة سنة مشمولة</small></a>
  <a href="../offres.html#ecommerce"><span>متجر إلكتروني</span><strong>{{prix:ecommerce}} MAD</strong><small>متجر متكامل، أداء إلكتروني مدمج، لوحة تحكم</small></a>
  <a href="../offres.html#premium"><span>موقع بريميوم</span><strong>{{prix:premium}}+ MAD</strong><small>تطبيق، CRM، تحسين متقدم لمحركات البحث، يُحدَّد السعر في موعد</small></a>
</div>$amw$, $amw$[["هل يمكن لتطبيق الويب أن يعوّض تطبيق الهاتف؟", "في حالات كثيرة، نعم: فضاء الزبائن، استقبال الطلبات، تتبع الملفات، الأدوات الداخلية. يُفتح على كل الهواتف دون تحميل. التطبيق الأصلي مبرر أساساً إذا احتجت إلى وظائف متقدمة في الهاتف."], ["كم يكلف تطبيق لدى AMweb؟", "التطبيقات تندرج ضمن الموقع البريميوم، ابتداءً من {{prix:premium}} درهم. السعر الدقيق يتوقف على الشاشات والوظائف، ويُحدَّد في موعد."]]$amw$::jsonb, $amw$[{"url": "https://en.wikipedia.org/wiki/Progressive_web_app", "label": "Progressive web app (Wikipedia)"}, {"url": "https://ar.wikipedia.org/wiki/%D8%AA%D8%B7%D8%A8%D9%8A%D9%82_%D9%85%D8%AD%D9%85%D9%88%D9%84", "label": "تطبيق محمول (ويكيبيديا)"}]$amw$::jsonb, $amw$سعر تطبيق هاتف المغرب, تكلفة تطوير تطبيق المغرب, إنشاء تطبيق المغرب, تطبيق حسب الطلب المغرب سعر, تطبيق ويب المغرب$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$prix-referencement-seo-maroc$amw$, $amw$ar$amw$, 11, $amw$سعر تحسين محركات البحث SEO في المغرب | AMweb$amw$, $amw$سعر تحسين محركات البحث SEO في المغرب: ما الذي تدفع مقابله فعلاً$amw$, $amw$تدقيق، تحسين، محتوى، بطاقة Google: ما الذي تشمله خدمة SEO في المغرب، كيف تُحتسب، والوعود التي يجب الحذر منها.$amw$, $amw$الظهور المحلي$amw$, $amw$seo$amw$, $amw$كثيراً ما يُباع تحسين محركات البحث كصندوق أسود. لكن خدمة SEO جادة تنقسم إلى مهام ملموسة يمكنك التحقق منها. إليك هذه المهام، وكيف تُحتسب.$amw$, $amw$<h2 id="ce-que-c-est">ما الذي يشمله SEO</h2>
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
<p>التحسين الأساسي لمحركات البحث مشمول في <strong>الموقع التعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong>، والتحسين المتقدم في <strong>المتجر الإلكتروني</strong> و<strong>الموقع البريميوم</strong>. بالنسبة لموقع موجود، ابدأ بـ<a href="../index.html#audit">تدقيقنا المجاني خلال 48 ساعة</a>: يُظهر ما يُفقدك الزوار، قبل أي إنفاق.</p>$amw$, $amw$[["هل تحسين محركات البحث مشمول عند إنشاء الموقع؟", "يجب أن يكون التحسين الأساسي مشمولاً دائماً: البنية، العناوين، الأوصاف، السرعة والإرسال إلى Google. لدى AMweb، هو مشمول في كل العروض، والتحسين المتقدم في المتجر الإلكتروني والموقع البريميوم."], ["متى تظهر نتائج SEO؟", "تظهر الآثار الأولى غالباً بعد بضعة أسابيع، والنتائج المتينة تُبنى على مدى عدة أشهر، حسب المنافسة وجودة المحتوى."]]$amw$::jsonb, $amw$[{"url": "https://developers.google.com/search/docs/fundamentals/seo-starter-guide?hl=ar", "label": "Google Search Central، دليل بدء تحسين محركات البحث"}, {"url": "https://ar.wikipedia.org/wiki/%D8%AA%D8%AD%D8%B3%D9%8A%D9%86_%D9%85%D8%AD%D8%B1%D9%83%D8%A7%D8%AA_%D8%A7%D9%84%D8%A8%D8%AD%D8%AB", "label": "تحسين محركات البحث (ويكيبيديا)"}]$amw$::jsonb, $amw$سعر SEO المغرب, سعر تحسين محركات البحث المغرب, SEO القنيطرة سعر, الظهور على Google الرباط سعر, وكالة SEO المغرب سعر$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$paiement-en-ligne-site-maroc$amw$, $amw$ar$amw$, 12, $amw$الأداء الإلكتروني على موقعك في المغرب: CMI، البطاقة، التوصيل$amw$, $amw$الأداء الإلكتروني على موقعك في المغرب: CMI، البطاقة أم الدفع عند الاستلام؟$amw$, $amw$قبول البطاقة البنكية على موقعك في المغرب: دور CMI، الإجراءات مع بنكك، الصفحات الإلزامية، ومكانة الدفع عند الاستلام.$amw$, $amw$التجارة الإلكترونية$amw$, $amw$apps$amw$, $amw$البيع عبر الإنترنت في المغرب يطرح بسرعة سؤال الأداء. البطاقة البنكية، الدفع عند الاستلام أم الاثنان؟ إليك كيف يعمل الأداء بالبطاقة، والإجراءات الواجب توقعها، ونصائحنا للبدء.$amw$, $amw$<h2 id="deux-modes">طريقتا الأداء الرئيسيتان</h2>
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
<p>أطلق متجرك بالدفع عند الاستلام بينما يتقدم طلبك لدى البنك، ثم أضف البطاقة. <strong>المتجر الإلكتروني</strong> لدينا بسعر <strong>{{prix:ecommerce}} درهم</strong> جاهز للطريقتين. اطلع أيضاً على <a href="prix-site-e-commerce-maroc.html">سعر المتجر الإلكتروني في المغرب</a>.</p>$amw$, $amw$[["هل يمكن قبول البطاقة البنكية على موقعك في المغرب؟", "نعم، بعقد قبول الأداء الإلكتروني الموقّع مع بنكك، والذي يمر عبر CMI. يجب أن يكون موقعك آمناً (HTTPS) وأن يعرض شروط البيع."], ["هل يجب امتلاك شركة لقبول الأداء بالبطاقة؟", "عموماً، نعم: يطلب البنك شركة مسجلة وحساباً مهنياً. استفسر لدى بنكك عن الوثائق المطلوبة بالضبط."], ["هل يكفي الدفع عند الاستلام للبدء؟", "نعم. إنه الطريقة الأكثر استعمالاً في المغرب، ويتيح إطلاق المتجر بينما يتقدم طلب الأداء بالبطاقة."]]$amw$::jsonb, $amw$[{"url": "https://www.cmi.co.ma/", "label": "CMI، المركز النقدي بين البنوك"}, {"url": "https://www.cndp.ma/", "label": "CNDP، حماية المعطيات الشخصية"}]$amw$::jsonb, $amw$الأداء الإلكتروني المغرب موقع, CMI أداء موقع, قبول البطاقة البنكية موقع المغرب, الدفع عند الاستلام المغرب, بوابة أداء المغرب$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$site-web-ou-instagram-maroc$amw$, $amw$ar$amw$, 13, $amw$موقع إلكتروني أم Instagram: ماذا تختار للبيع في المغرب؟$amw$, $amw$موقع إلكتروني أم صفحة Instagram: ماذا تختار للبيع في المغرب؟$amw$, $amw$Instagram يجذب، والموقع الإلكتروني يُقنع ويبيع. نقاط قوة وحدود كل منهما، المخاطر الواجب معرفتها، والطريقة الصحيحة لاستعمالهما معاً.$amw$, $amw$اختيار الموقع$amw$, $amw$marketing$amw$, $amw$كثير من المحلات المغربية بدأت على Instagram، والأمر ينجح. إذن لماذا موقع إلكتروني؟ لأن الاثنين لا يقومان بالعمل نفسه. إليك كيف تختار، أو بالأحرى كيف تجعلهما يعملان معاً.$amw$, $amw$<h2 id="instagram">ما يتقنه Instagram</h2>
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
<p>إذا كنت تبيع جيداً على Instagram، فـ<strong>المتجر الإلكتروني</strong> بسعر <strong>{{prix:ecommerce}} درهم</strong> سيوفر لك الوقت منذ الشهر الأول. وإذا كنت تريد أساساً أن يجدك الزبائن ويتواصلوا معك، فـ<strong>الموقع التعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong> يكفي. اطلع أيضاً على صفحتنا (بالفرنسية) الخاصة بـ<a href="../../creation-site-web-boutique-vetements.html">محلات الملابس</a> ومقارنتنا <a href="site-vitrine-ou-e-commerce.html">موقع تعريفي أم متجر إلكتروني</a>.</p>$amw$, $amw$[["هل يمكن البيع على Instagram فقط في المغرب؟", "نعم، كثير من المحلات تفعل ذلك. لكن كل عملية بيع تتطلب رسائل، والظهور يتوقف على المنصة، وGoogle نادراً ما يجدك. الموقع يكمّل Instagram ويستقبل الطلبات نيابة عنك."], ["هل يمكن لموقعي عرض منشوراتي على Instagram؟", "نعم، ويمكن لمنشوراتك أن تحيل إلى صفحات المنتجات على الموقع، جاهزة للطلب."]]$amw$::jsonb, $amw$[{"url": "https://ar.wikipedia.org/wiki/%D8%AA%D8%AC%D8%A7%D8%B1%D8%A9_%D8%A5%D9%84%D9%83%D8%AA%D8%B1%D9%88%D9%86%D9%8A%D8%A9", "label": "تجارة إلكترونية (ويكيبيديا)"}, {"url": "https://datareportal.com/reports/digital-2026-morocco", "label": "DataReportal, Digital 2026: Morocco"}]$amw$::jsonb, $amw$موقع إلكتروني أم Instagram, البيع على Instagram المغرب, Instagram أم متجر إلكتروني, هل أحتاج موقعاً إلكترونياً المغرب, متجر Instagram المغرب$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
insert into public.articles (slug, lang, ordre, titre_seo, h1, description, categorie, image, chapo, corps, faq, sources, mots_cles, publie, date_pub) values ($amw$menu-qr-code-restaurant-maroc$amw$, $amw$ar$amw$, 14, $amw$قائمة طعام برمز QR للمطاعم والمقاهي في المغرب | AMweb$amw$, $amw$قائمة طعام برمز QR للمطاعم والمقاهي في المغرب: كيف تنجزها بشكل صحيح$amw$, $amw$قائمة الطعام برمز QR في المغرب: كيف تعمل، قائمة PDF أم قائمة ويب، الأخطاء الواجب تجنبها، وكيف تربطها بموقعك وبـGoogle.$amw$, $amw$المهن$amw$, $amw$build$amw$, $amw$فرضت قائمة الطعام برمز QR نفسها في المقاهي والمطاعم. لكن بين رمز QR يفتح ملف PDF غير مقروء وقائمة رقمية حقيقية، الفرق كبير. إليك كيف تنجزها بشكل صحيح.$amw$, $amw$<h2 id="principe">المبدأ</h2>
<p><a href="https://ar.wikipedia.org/wiki/%D8%B1%D9%85%D8%B2_%D8%A7%D9%84%D8%A7%D8%B3%D8%AA%D8%AC%D8%A7%D8%A8%D8%A9_%D8%A7%D9%84%D8%B3%D8%B1%D9%8A%D8%B9%D8%A9" target="_blank" rel="noopener">رمز QR</a> الموضوع على الطاولة يحيل إلى قائمتك. يمسحه الزبون بكاميرا هاتفه ويطّلع على القائمة، دون تطبيق. بالنسبة لك، يعني ذلك قوائم ورقية أقل تُعاد طباعتها مع كل تغيير في الأسعار.</p>

<h2 id="pdf-ou-web">قائمة PDF أم قائمة ويب؟</h2>
<ul>
<li><strong>قائمة PDF</strong> سهلة الإعداد، لكنها تُجبر على التكبير، وتُحمَّل ببطء ويجب إعادتها مع كل تغيير.</li>
<li><strong>قائمة الويب</strong> صفحة حقيقية، مقروءة على كل الهواتف، بفئات وصور وأسعار. تعدّلها في ثوانٍ، والقائمة نفسها تُستعمل على موقعك وعلى Google.</li>
</ul>
<p>قائمة الويب هي الاختيار الأفضل في أغلب الأحيان: إنها القائمة نفسها لزبائنك في القاعة ولمن يبحثون عنك عبر الإنترنت.</p>

<h2 id="bonnes-pratiques">الممارسات الجيدة</h2>
<ol>
<li><strong>رمز QR دائم</strong> يشير إلى عنوان على موقعك: تغيّر القائمة، لا رمز QR.</li>
<li><strong>فئات واضحة</strong>: الفطور، المشروبات الساخنة، العصائر، الأطباق، التحلية.</li>
<li><strong>أسعار محيّنة دائماً</strong>، وإخفاء الأطباق غير المتوفرة.</li>
<li><strong>صور حقيقية</strong> لمنتجاتك الأكثر طلباً.</li>
<li><strong>الفرنسية والعربية</strong>، والإنجليزية إذا كنت تستقبل سياحاً.</li>
<li><strong>قائمة ورقية احتياطية</strong> للزبائن الذين يفضلونها.</li>
</ol>

<h2 id="erreurs">الأخطاء الشائعة</h2>
<ul>
<li>رمز QR منشأ بخدمة مجانية تنتهي صلاحيتها أو تعرض إعلانات.</li>
<li>رمز QR صغير جداً أو متضرر أو سيئ الإضاءة على الطاولة.</li>
<li>قائمة لا تعمل دون اتصال جيد: يجب أن يكون الولوج إلى الـWi-Fi سهلاً.</li>
</ul>

<h2 id="site-et-google">ربطها بموقعك وبـGoogle</h2>
<p>قائمة الويب المستضافة على موقعك تعمل أيضاً لصالح ظهورك على Google: يفهم Google ما تقدّمه ويُظهرك في عمليات بحث مثل «فطور القنيطرة» أو «برانش الرباط». أضف رابط القائمة إلى <a href="apparaitre-sur-google-maps-kenitra.html">بطاقتك على Google</a> وإلى السيرة في Instagram.</p>

<h2 id="chez-amweb">لدى AMweb</h2>
<p>قائمة الطعام الإلكترونية ورمز QR الخاص بها مشمولان في مواقعنا (صفحات بالفرنسية) الخاصة بـ<a href="../../creation-site-web-restaurant.html">المطاعم</a> و<a href="../../creation-site-web-coffee-shop.html">المقاهي</a>، ابتداءً من <strong>الموقع التعريفي</strong> بسعر <strong>{{prix:vitrine}} درهم</strong>. تعدّل أطباقك وأسعارك بنفسك. اطلع أيضاً على قائمة التحقق الخاصة بـ<a href="site-restaurant-kenitra.html">موقع مطعم في القنيطرة</a>.</p>$amw$, $amw$[["هل يجب إعادة رمز QR عندما تتغير القائمة؟", "لا، إذا كان رمز QR يشير إلى صفحة على موقعك: تعدّل القائمة، ويبقى رمز QR نفسه."], ["هل تساعد قائمة الطعام برمز QR على الظهور في Google؟", "نعم، إذا كانت قائمة ويب على موقعك الخاص. يقرأ Google أطباقك وأسعارك، مما يساعد في عمليات البحث المحلية."]]$amw$::jsonb, $amw$[{"url": "https://ar.wikipedia.org/wiki/%D8%B1%D9%85%D8%B2_%D8%A7%D9%84%D8%A7%D8%B3%D8%AA%D8%AC%D8%A7%D8%A8%D8%A9_%D8%A7%D9%84%D8%B3%D8%B1%D9%8A%D8%B9%D8%A9", "label": "رمز الاستجابة السريعة (ويكيبيديا)"}, {"url": "https://www.google.com/intl/ar/business/", "label": "Google Business Profile"}]$amw$::jsonb, $amw$قائمة طعام QR المغرب, منيو QR مطعم, قائمة رقمية مقهى المغرب, إنشاء قائمة طعام QR, منيو QR القنيطرة$amw$, true, $amw$2026-11-16$amw$) on conflict (slug, lang) do nothing;
