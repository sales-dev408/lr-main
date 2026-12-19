// Canonical vendor placement rules used by the v1.0.6 directory audit.
// The rules are deliberately conservative: generic labels never cause a
// downgrade by themselves, while positive retail/service/health evidence does.

const norm = (value) => String(value ?? '').trim().toLowerCase();

const MANUAL_TYPE_OVERRIDES = new Map(Object.entries({
  // Downtown Phoenix local retail/service businesses imported with the generic
  // "Locally-Owned & Operated" label and incorrectly typed as restaurants.
  'amor collective': ['boutique', 'Latina-owned retail collective'],
  "bud's glass joint": ['other', 'glass shop/service'],
  'city pawsh': ['other', 'pet care and supplies'],
  'conceptually social catering': ['other', 'catering service'],
  modpop: ['boutique', 'fashion boutique'],
  'pickers play shop': ['boutique', 'vintage games and collectibles shop'],
  'renaissance fine jewelers @ orpheum lofts': ['boutique', 'jewelry retailer'],
  'rep your brand marketplace': ['other', 'printing and brand services'],
  'retail therapy az': ['boutique', 'clothing and gift boutique'],
  'stardust & sage': ['boutique', 'crystals and apothecary retail'],
  'straw & wool': ['boutique', 'hat and apparel boutique'],
  'suits at keystone by barry': ['boutique', 'clothing boutique'],
  'sweet crimes candy vault': ['cafe', 'candy and dessert shop'],
  'the kallie edit': ['boutique', "women's clothing boutique"],

  // Sports/venues/retail and civic entries imported into the generic Dining bucket.
  'block 23': ['other', 'mixed-use venue'],
  'chase field': ['other', 'sports venue'],
  'fanduel sportsbook @ mortgage matchup center': ['other', 'sportsbook venue'],
  "fry's food & drug phoenix": ['other', 'grocery store'],
  'historic grand avenue': ['other', 'neighborhood/venue listing'],
  'luhrs city center': ['other', 'commercial building'],
  'cham pang lanes': ['other', 'bowling and entertainment venue'],
  'aventura catering': ['other', 'catering service'],

  // Convenience/grocery entries incorrectly treated as quick-service restaurants.
  'bad habits superstore': ['other', 'liquor/tobacco convenience retail'],
  'milk and honey store': ['other', 'market/convenience retail'],
  'whole foods market': ['other', 'grocery store'],

  // Sports team retail.
  'd-backs team shop - chase field': ['boutique', 'sports apparel retail'],
  'team shops @ mortgage matchup center': ['boutique', 'sports apparel retail'],

  // Misc manually verified placements.
  'one stop nutrition - cityscape': ['cafe', 'smoothies, coffee, and healthy eats'],
  'hive grab n go': ['restaurant', 'grab-and-go food counter'],
  'pretty penny': ['restaurant', 'small-plates restaurant'],
  'blossom on main': ['boutique', 'home decor and gift boutique'],
  'henna shoppe': ['beauty', 'henna and beauty products'],
  'chula seafood': ['restaurant', 'seafood restaurant and market'],
  'mesa padel club': ['other', 'sports and recreation venue'],
  'claw zone': ['other', 'arcade entertainment venue'],
  'matage custom framing': ['other', 'custom framing service'],
  'hazel & violet letterpress printshop': ['other', 'print and letterpress service'],
  miniso: ['boutique', 'gifts and household retail'],
  'mekong plaza': ['other', 'shopping center'],
  'tan hua': ['other', 'herbal and specialty products'],
  'last exit live': ['other', 'live music venue'],
  "phoenix park 'n swap": ['other', 'swap meet venue'],
  'mia culpa cocktail lounge': ['bar', 'cocktail lounge'],
  'drop dead gorgeous': ['bar', 'cocktail lounge'],
  'alter ego': ['bar', 'cocktail lounge'],
  'c.a.s.a cantina': ['bar', 'cantina and nightlife venue'],
  'crust simply italian': ['restaurant', 'Italian restaurant'],
  "diamond don's legendary steak & cocktails": ['restaurant', 'steakhouse restaurant'],
  'diamonds sports grille': ['restaurant', 'sports grill restaurant'],
  'salt + gila pool deck restaurant': ['restaurant', 'poolside restaurant'],
  'university sports grill': ['restaurant', 'sports grill restaurant'],
  "zipp's sports grill": ['restaurant', 'sports grill restaurant'],

  // Canonical subtype choices for duplicate listings imported once as a
  // cuisine/food business and once under the generic downtown "Bar" bucket.
  'blanco cocina + cantina': ['restaurant', 'Mexican restaurant'],
  'the henry': ['restaurant', 'restaurant'],
  'sake haus': ['restaurant', 'sushi restaurant'],
  'cornish pasty co.': ['restaurant', 'British restaurant'],
  'rosso italian': ['restaurant', 'Italian restaurant'],
  'arizona deli company': ['restaurant', 'deli restaurant'],
  'original chopshop': ['restaurant', 'fast-casual restaurant'],
  'original chop shop': ['restaurant', 'fast-casual restaurant'],
  'blue corn cafe & bakery': ['restaurant', 'Mexican restaurant and bakery'],
  "mrs. white's golden rule cafe": ['restaurant', 'soul-food restaurant'],
  'dust cutter': ['restaurant', 'restaurant and bar'],
  "hanny's": ['restaurant', 'restaurant and bar'],
  'dog haus biergarten': ['restaurant', 'restaurant and beer garden'],
  'the rose garden': ['bar', 'cocktail lounge'],
  'the arrogant butcher': ['restaurant', 'steakhouse restaurant'],
  coabana: ['restaurant', 'Cuban restaurant'],
  'gallo blanco': ['restaurant', 'Mexican restaurant'],
  'the thread cafecito': ['cafe', 'coffee shop'],
  'snakes & lattes': ['cafe', 'board-game cafe'],
  'goat and ram': ['restaurant', 'pizza restaurant'],
  "jarrod's coffee, tea & gallery": ['cafe', 'coffee shop and gallery'],
  'lonestar music depot': ['boutique', 'music and instrument retail'],
  'sun devil marketplace': ['boutique', 'campus retail and gifts'],
  'palabras bilingual bookstore': ['boutique', 'bilingual bookstore'],
  'renaissance fine jewelers': ['boutique', 'jewelry retailer'],
  '810 entertainment': ['other', 'bowling and entertainment venue'],
  'the nash': ['other', 'jazz performance venue'],
}));

const MANUAL_PREFIX_OVERRIDES = [
  [/^circle k(?:\s+store)?\b/i, 'other', 'convenience store'],
  [/^(cvs|walgreens|albertsons|fry's).*pharmacy\b/i, 'beauty', 'pharmacy'],
  [/^capsule\b/i, 'beauty', 'pharmacy'],
  [/^dairy queen\b/i, 'cafe', 'ice cream and dessert shop'],
  [/^snakes & lattes\b/i, 'cafe', 'board-game cafe'],
  [/^the vig\b/i, 'restaurant', 'restaurant and tavern'],
  [/^casa de julia\b/i, 'restaurant', 'restaurant and bar'],
  [/^adams table\b/i, 'restaurant', 'hotel restaurant'],
  [/^aroma india\b/i, 'restaurant', 'Indian restaurant'],
  [/^nook kitchen\b/i, 'restaurant', 'restaurant'],
  [/^moira sushi\b/i, 'restaurant', 'sushi restaurant'],
  [/^morning squeeze\b/i, 'restaurant', 'breakfast and brunch restaurant'],
];

const GROCERY_OR_CONVENIENCE_RE = /(grocery|supermarket|convenience|food & drug|whole foods|farmers'? market|marketplace|liquor\/convenience)/i;
const ACADEMIC_HEALTH_RE = /(asu health sciences|academic|classroom|school of|healthcare education|nursing excellence)/i;
const BEAUTY_RE = /(beauty|barber|salon|nail|lash|brow\b|spa\b|hair|tattoo|piercing|wellness|fitness|gym\b|yoga|pilates|crossfit|massage|chiropract|physical therapy|dental|dentist|orthodont|optometr|eyecare|vision care|medical clinic|urgent care|pharmacy|health & beauty|health and beauty|med spa|medspa|skin care|skincare|wax|threading|esthetic|cosmetic|iv hydration|acupuncture|optical|^ymca$)/i;
const RETAIL_RE = /(boutique|apparel|clothing|jewelry|eyewear|gift|books\b|bookstore|florist|flowers?\b|home d[eé]cor|antiques?|vintage|thrift|shoes?\b|fashion|accessories|sporting goods|records?|music\/|comics?|collectibles|toys?\b|games\/?electronics|pet supplies|furniture\/home|crafts\/?fabric|specialty retail|^shopping$|^specialty$|used books|sports apparel)/i;
const RETAIL_SERVICE_RE = /(repair|alterations|upholstery|printshop|letterpress|framing)/i;
const CAFE_RE = /(caf[eé]|coffee|espresso|tea\b|boba|bagel|juice|smoothie|açaí|acai|bakery|doughnut|donut|dessert|ice cream)/i;
const RESTAURANT_RE = /(restaurant|restaurants|dining|small plates|grill|pizza|mexican|taco|taqueria|burger|bbq|bar-?b-?que|breakfast|brunch|diner|sandwich|sushi|ramen|pho\b|thai|italian|chinese|japanese|korean|indian|mediterranean|seafood|steak|wing|deli|eatery|kitchen|bistro|cafeteria|poke|vegan|vegetarian|southern|cajun|vietnamese|filipino|hawaiian|ethiopian|african|latin|american|british|cuban|buffet|salad|chicken|frybread|soul food|fast[- ]casual|fast food|quick service|hot dogs?|gyros?|dim sum|caribbean|mongolian|pakistani|venezuelan|taiwanese|middle eastern)/i;
const FOOD_TYPES = new Set(['restaurant', 'bar', 'cafe']);

function firstSegment(category) {
  return norm(String(category ?? '').split('/')[0]);
}

function manualTypeOverride(name) {
  const key = norm(name).replace(/\s+/g, ' ');
  const exact = MANUAL_TYPE_OVERRIDES.get(key);
  if (exact) return { vendorType: exact[0], reason: exact[1], source: 'manual' };
  for (const [pattern, vendorType, reason] of MANUAL_PREFIX_OVERRIDES) {
    if (pattern.test(String(name ?? ''))) return { vendorType, reason, source: 'manual' };
  }
  return null;
}

export function canonicalVendorType(vendor) {
  const manual = manualTypeOverride(vendor.name);
  if (manual) return manual;

  const category = String(vendor.category ?? '');
  const cat = norm(category);
  const first = firstSegment(category);
  const current = norm(vendor.vendor_type) || 'other';

  if (/^pharmacy(\/|$)/i.test(cat)) {
    return { vendorType: 'beauty', reason: 'pharmacy category', source: 'category' };
  }

  // Grocery and department stores remain shopping even when they contain a
  // pharmacy; the pharmacy is not the primary consumer-facing listing here.
  if (GROCERY_OR_CONVENIENCE_RE.test(cat)) {
    return { vendorType: 'other', reason: 'grocery, market, or convenience retail', source: 'category' };
  }

  if ((BEAUTY_RE.test(first) || /^ymca$|^university fitness$/i.test(cat)) && !ACADEMIC_HEALTH_RE.test(cat)) {
    return { vendorType: 'beauty', reason: 'health, beauty, fitness, or wellness category', source: 'category' };
  }

  // Food evidence is stronger than broad retail/service labels. Subtype is
  // inferred from the leading category segment first because imports use the
  // first segment as the primary classification.
  if (CAFE_RE.test(first)) {
    return { vendorType: 'cafe', reason: 'cafe, coffee, bakery, dessert, or juice category', source: 'category' };
  }
  if (/^(bar\b|pub\b|brewery\b|brewpub\b|cidery\b|cocktail\b|sports bar\b|wine bar\b|rooftop bar\b|beer\b|irish pub\b|gastropub\b|speakeasy\b|nightclub\b|hookah\b)/i.test(first)) {
    return { vendorType: 'bar', reason: 'bar or nightlife category', source: 'category' };
  }
  if (RESTAURANT_RE.test(cat) || first === 'asian' || /asian[- ]inspired|asian food/i.test(cat)) {
    return { vendorType: 'restaurant', reason: 'restaurant or cuisine category', source: 'category' };
  }

  // Retail refinement inside Shopping. Repair/alteration shops stay in the
  // services-oriented "other" bucket rather than the boutique/retail filter.
  if (!/arcade|entertainment|theater|recreation/i.test(cat) && RETAIL_RE.test(cat) && !RETAIL_SERVICE_RE.test(cat)) {
    return { vendorType: 'boutique', reason: 'retail category', source: 'category' };
  }

  // Preserve valid existing food placements for ambiguous labels such as
  // "Quick Service" rather than guessing that every ambiguous row is retail.
  if (FOOD_TYPES.has(current)) {
    return { vendorType: current, reason: 'existing food placement preserved for ambiguous category', source: 'fallback' };
  }

  if (current === 'boutique') {
    return { vendorType: 'boutique', reason: 'existing retail placement preserved', source: 'fallback' };
  }

  return { vendorType: 'other', reason: 'services, venue, civic, or uncategorised business', source: 'fallback' };
}

const GENERIC_CUISINE = new Set([
  '', 
  'restaurant', 'dining', 'food', 'foods', 'quick service', 'fast-casual', 'fast food',
  'locally-owned & operated', 'pro sports', 'bar & grill', 'bars & breweries',
  'bars, breweries & taprooms', 'fine dining', 'family-friendly', 'venue',
]);

function cleanToken(token) {
  return norm(token).replace(/\s+/g, ' ');
}

function cuisineToken(value) {
  const token = cleanToken(value);
  if (!token || GENERIC_CUISINE.has(token)) return null;
  if (/^mexican\b/.test(token)) return 'mexican';
  if (/^italian\b/.test(token)) return 'italian';
  if (/^pizza\b|pizza$/.test(token)) return 'pizza';
  if (/^sushi\b/.test(token)) return 'sushi';
  if (/^ramen\b/.test(token)) return 'ramen';
  if (/^japanese\b/.test(token)) return 'japanese';
  if (/^chinese\b/.test(token)) return 'chinese';
  if (/^korean\b/.test(token)) return 'korean';
  if (/^thai\b/.test(token)) return 'thai';
  if (/^vietnamese\b/.test(token)) return 'vietnamese';
  if (/^indian\b/.test(token)) return 'indian';
  if (/^pakistani\b/.test(token)) return 'pakistani';
  if (/^mediterranean\b/.test(token)) return 'mediterranean';
  if (/^middle eastern\b/.test(token)) return 'middle eastern';
  if (/^greek\b/.test(token)) return 'greek';
  if (/^seafood\b/.test(token)) return 'seafood';
  if (/^steak\b/.test(token)) return 'steakhouse';
  if (/^steakhouse\b/.test(token)) return 'steakhouse';
  if (/^burger/.test(token)) return 'burgers';
  if (/^sandwich/.test(token)) return 'sandwiches';
  if (/^chicken\b|^fried chicken\b|^wings?\b/.test(token)) return 'chicken';
  if (/^breakfast\b/.test(token)) return 'breakfast';
  if (/^brunch\b/.test(token)) return 'brunch';
  if (/^bbq\b/.test(token)) return 'bbq';
  if (/^hawaiian\b/.test(token)) return 'hawaiian';
  if (/^caribbean\b/.test(token)) return 'caribbean';
  if (/^cuban\b/.test(token)) return 'cuban';
  if (/^british\b/.test(token)) return 'british';
  if (/^southern\b/.test(token)) return 'southern';
  if (/^soul food\b/.test(token)) return 'soul food';
  if (/^native american\b/.test(token)) return 'native american';
  if (/^southwestern american\b/.test(token)) return 'southwestern american';
  if (/^new american\b/.test(token)) return 'new american';
  if (/^american\b/.test(token)) return 'american';
  if (/^south american\b/.test(token)) return 'south american';
  if (/^venezuelan\b/.test(token)) return 'venezuelan';
  if (/^pan-?latin\b|^latin\b/.test(token)) return 'latin american';
  if (/^healthy\b/.test(token)) return 'healthy';
  if (/^salad\b/.test(token)) return 'salad';
  if (/^deli\b/.test(token)) return 'deli';
  if (/^asian\b/.test(token)) return 'asian';
  if (/^(dessert|ice cream|bakery|donuts?|vegan|vegetarian|mongolian|filipino|ethiopian|taiwanese|dim sum|hot dogs?|poke|frybread|eclectic)\b/.test(token)) return token;
  return null;
}

export function canonicalCuisine(vendorType, category, existingCuisine) {
  if (vendorType !== 'restaurant') return null;

  const existing = cuisineToken(existingCuisine);
  if (existing && !existing.includes('/')) return existing;

  const first = cuisineToken(firstSegment(category));
  if (first) return first;

  const cat = norm(category);
  if (/mexican|taco|taqueria|burrito|tex-?mex/.test(cat)) return 'mexican';
  if (/southwestern/.test(cat)) return 'southwestern american';
  if (/native american|frybread/.test(cat)) return 'native american';
  if (/south american/.test(cat)) return 'south american';
  if (/venezuelan/.test(cat)) return 'venezuelan';
  if (/pan-?latin|latin american/.test(cat)) return 'latin american';
  if (/italian|pasta/.test(cat)) return 'italian';
  if (/pizza/.test(cat)) return 'pizza';
  if (/sushi/.test(cat)) return 'sushi';
  if (/ramen/.test(cat)) return 'ramen';
  if (/japanese/.test(cat)) return 'japanese';
  if (/chinese|dim sum|hot pot/.test(cat)) return 'chinese';
  if (/korean/.test(cat)) return 'korean';
  if (/thai/.test(cat)) return 'thai';
  if (/vietnamese|pho\b|bánh mì|banh mi/.test(cat)) return 'vietnamese';
  if (/indian|pakistani|punjabi/.test(cat)) return 'indian';
  if (/mediterranean|greek|middle eastern|lebanese/.test(cat)) return 'mediterranean';
  if (/seafood|fish/.test(cat)) return 'seafood';
  if (/bbq|bar-?b-?que/.test(cat)) return 'bbq';
  if (/breakfast|brunch/.test(cat)) return 'breakfast';
  if (/burger/.test(cat)) return 'burgers';
  if (/sandwich|deli/.test(cat)) return 'sandwiches';
  if (/steak/.test(cat)) return 'steakhouse';
  if (/chicken|wing/.test(cat)) return 'chicken';
  if (/salad|healthy|bowls?/.test(cat)) return 'healthy';
  if (/vegan|vegetarian/.test(cat)) return 'vegan';
  if (/hawaiian|poke/.test(cat)) return 'hawaiian';
  if (/caribbean|jamaican/.test(cat)) return 'caribbean';
  if (/cuban/.test(cat)) return 'cuban';
  if (/british/.test(cat)) return 'british';
  if (/southern|soul food/.test(cat)) return 'southern';
  if (/american|diner|grill|comfort/.test(cat)) return 'american';
  return null;
}

export function isFoodType(type) {
  return FOOD_TYPES.has(norm(type));
}
