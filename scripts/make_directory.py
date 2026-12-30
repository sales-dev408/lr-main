import json
import os
import re
import psycopg2
from docx import Document
from docx.shared import Pt
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENV = os.path.join(BASE, 'backend', '.env')
OUT_PATH = os.path.join(BASE, 'lr-deals directory.docx')

env = open(ENV).read()
DB = re.search(r'DATABASE_URL=["\']?([^"\'\n]+)', env).group(1)


def add_hyperlink(paragraph, url, text):
    part = paragraph.part
    r_id = part.relate_to(url, 'http://schemas.openxmlformats.org/officeDocument/2006/relationships/hyperlink', is_external=True)
    hyperlink = OxmlElement('w:hyperlink')
    hyperlink.set(qn('r:id'), r_id)
    run = OxmlElement('w:r')
    rPr = OxmlElement('w:rPr')
    color = OxmlElement('w:color'); color.set(qn('w:val'), '0563C1')
    u = OxmlElement('w:u'); u.set(qn('w:val'), 'single')
    rPr.append(color); rPr.append(u)
    run.append(rPr)
    t = OxmlElement('w:t'); t.text = text
    run.append(t)
    hyperlink.append(run)
    paragraph._p.append(hyperlink)


def norm(s):
    return re.sub(r'[^a-z0-9]', '', (s or '').lower())


ADDR_ABBR = {
    'st': 'street', 'ave': 'avenue', 'dr': 'drive', 'rd': 'road',
    'blvd': 'boulevard', 'ln': 'lane', 'pkwy': 'parkway', 'hwy': 'highway',
    'ter': 'terrace', 'pl': 'place', 'ct': 'court', 'cir': 'circle',
    'sq': 'square', 'ste': 'suite', 'apt': 'apartment', 'n': 'north',
    's': 'south', 'e': 'east', 'w': 'west', 'mt': 'mount',
}

def norm_addr(s):
    words = re.findall(r'[a-z0-9]+', (s or '').lower())
    words = [w for w in words if w not in ('az', 'arizona') and not re.match(r'85\d{3}$', w)]
    return ''.join(ADDR_ABBR.get(w, w) for w in words)


# ---------- canonical label rules: (section, label, regex on token) ----------
RULES = [
    # ---- FOOD ----
    ('FOOD & DRINK', 'Mexican & Latin American', r'mexic|tex-?mex|taco|burrito|birria|marisco|oaxaca|chihuahua|latin|south american|venezuel|pan-?latin|empanada'),
    ('FOOD & DRINK', 'American', r'\bamerican\b|new american|southwestern|contemporary american|mesquite|live-?fire|grill|gastropub|diner|comfort food|\bbistro\b'),
    ('FOOD & DRINK', 'Burgers', r'burger'),
    ('FOOD & DRINK', 'Pizza', r'pizza'),
    ('FOOD & DRINK', 'Italian', r'italian|pasta'),
    ('FOOD & DRINK', 'Steakhouse', r'steak'),
    ('FOOD & DRINK', 'BBQ', r'\bbbq\b|barbecue|bar-b-?q'),
    ('FOOD & DRINK', 'Seafood', r'seafood|fish & chips|fish and chips|oyster'),
    ('FOOD & DRINK', 'Chicken & Wings', r'chicken|wings|fried chicken'),
    ('FOOD & DRINK', 'Sandwiches, Deli & Quick Eats', r'sandwich|deli|quick eats|quick service|hot ?dog|grilled cheese|fast-?casual|casual food|panini|wrap'),
    ('FOOD & DRINK', 'Breakfast & Brunch', r'breakfast|brunch|bagel'),
    ('FOOD & DRINK', 'Coffee, Tea & Juice', r'coffee|caf[e\xe9\xf8]|tea|boba|juice|espresso'),
    ('FOOD & DRINK', 'Bakery & Donuts', r'bakery|donut|pastr|dessert/bakery|panaderia|bread'),
    ('FOOD & DRINK', 'Desserts & Ice Cream', r'dessert|ice cream|shave ice|cookie|cookies|sweets|frozen yogurt|froyo|paleta'),
    ('FOOD & DRINK', 'Chinese', r'chinese|dim sum|dumpling|hot pot|noodle'),
    ('FOOD & DRINK', 'Japanese & Sushi', r'japanese|sushi|ramen|sake|izakaya|poke'),
    ('FOOD & DRINK', 'Thai', r'thai'),
    ('FOOD & DRINK', 'Korean', r'korean'),
    ('FOOD & DRINK', 'Vietnamese', r'vietnam|pho|b.nh'),
    ('FOOD & DRINK', 'Indian & Pakistani', r'indian|pakistani|punjabi'),
    ('FOOD & DRINK', 'Asian - Other', r'asian|mongolian|taiwanese|filipino|cambodian|laotian'),
    ('FOOD & DRINK', 'Mediterranean & Middle Eastern', r'mediterranean|greek|middle eastern|lebanese|falafel|gyro|pita'),
    ('FOOD & DRINK', 'Hawaiian', r'hawaiian'),
    ('FOOD & DRINK', 'Healthy, Salads & Vegetarian', r'healthy|vegetarian|vegan|salad|bowls|smoothie|a.a.|gluten-?free|fresh'),
    ('FOOD & DRINK', 'Fine Dining', r'fine dining|upscale|small plates|revolving'),
    ('FOOD & DRINK', 'Soul Food & Southern', r'soul food|southern|frybread|native american'),
    ('FOOD & DRINK', 'Caribbean & Cuban', r'caribbean|cuban'),
    ('FOOD & DRINK', 'International & Specialty', r'international|british|eclectic|buffet|european|german|french|african|ethiopian|fusion'),
    ('FOOD & DRINK', 'Fast Food', r'fast food'),
    ('FOOD & DRINK', 'Restaurants - General', r'restaurant|dining|food trucks?\b|eatery|kitchen|catering|family-?friendly|food\b'),
    # ---- NIGHTLIFE ----
    ('BARS & NIGHTLIFE', 'Breweries & Taprooms', r'brewery|breweries|taproom|beer garden|cidery|beer\b|brewing'),
    ('BARS & NIGHTLIFE', 'Cocktail Bars & Speakeasies', r'cocktail|speakeasy|whiskey|distillery|mixology|martini'),
    ('BARS & NIGHTLIFE', 'Wine Bars', r'wine bar|wine\b'),
    ('BARS & NIGHTLIFE', 'Sports Bars', r'sports bar'),
    ('BARS & NIGHTLIFE', 'Nightclubs & Live Music', r'nightclub|nightlife|live music|music venue|club\b|dance club|karaoke|concert'),
    ('BARS & NIGHTLIFE', 'Bars, Pubs & Lounges', r'^(?!.*(?:cocktail|wine|sports|beer|nightclub|brew|arcade|board-?game)).*(?:\bbar\b|pub|lounge|dive|rooftop|hookah|saloon|tavern|tap\b|drinks)'),
    # ---- SHOPPING ----
    ('SHOPPING', 'Clothing & Apparel', r'clothing|apparel|fashion|suits|boutique|wear\b|dress'),
    ('SHOPPING', 'Shoes & Footwear', r'shoe|footwear|sneaker|boot\b(?! repair)'),
    ('SHOPPING', 'Jewelry, Eyewear & Accessories', r'jewelry|jewel|eyewear|optical|accessor|watch'),
    ('SHOPPING', 'Books, Gifts & Toys', r'book|gift|stationery|toy|comic|anime|novelty|cards\b'),
    ('SHOPPING', 'Antiques & Vintage', r'antique|vintage|thrift|consignment|resale|used'),
    ('SHOPPING', 'Collectibles & Games', r'collectible|games?\b|hobby'),
    ('SHOPPING', 'Grocery & Markets', r'grocery|market|farmers|butcher|produce|supermarket|foods\b|gourmet|meat\b'),
    ('SHOPPING', 'Home, Furniture & Decor', r'home|furniture|decor|crafts|fabric|household|appliance|hardware'),
    ('SHOPPING', 'Sporting Goods & Outdoor', r'sporting|golf|outdoor|athletic shoes|running'),
    ('SHOPPING', 'Beauty & Cosmetics', r'cosmetic|beauty supply|makeup|fragrance'),
    ('SHOPPING', 'Pharmacy, Convenience & Liquor', r'pharmacy|convenience|liquor|tobacco|smoke|vape|cigarette'),
    ('SHOPPING', 'Electronics & Wireless', r'electronic|wireless|phone|computer|tech'),
    ('SHOPPING', 'Florists', r'florist|flower|floral'),
    ('SHOPPING', 'Music & Records', r'record|music|piano|vinyl|instrument|movies'),
    ('SHOPPING', 'Malls & Shopping Centers', r'mall|shopping center|shopping/services|shopping/entertainment|shopping\b|retail center|plaza'),
    ('SHOPPING', 'Pet Supplies', r'pet supplies|pet/outdoor|pet\b'),
    ('SHOPPING', 'Specialty & Other Retail', r'specialty|retail|individual businesses|individual tenants|department|general store'),
    # ---- THINGS TO DO ----
    ('THINGS TO DO', 'Museums, Art & Culture', r'museum|arts? & culture|\bart\b|galler|exhibit|cultural|history|science center'),
    ('THINGS TO DO', 'Theater & Performing Arts', r'theater|theatre|performing arts|comedy|dance|puppet|magic|improv|ballet|opera|symphony'),
    ('THINGS TO DO', 'Movies & Cinema', r'cinema|movie'),
    ('THINGS TO DO', 'Music & Event Venues', r'venue|concert|event|amphitheater|arena|auditorium'),
    ('THINGS TO DO', 'Entertainment & Games', r'entertainment|arcade|escape|bowling|photo booth|claw|laser|mini golf|board-?game|pool hall|skating'),
    ('THINGS TO DO', 'Sports & Recreation', r'pro sports|recreation|ymca|fitness|athletic|sport|gym\b|climbing|hiking|park\b|swim'),
    ('THINGS TO DO', 'Attractions & Activities', r'tourist|attraction|zoo|garden|tour\b|landmark'),
    # ---- BEAUTY ----
    ('BEAUTY & PERSONAL CARE', 'Barbershops', r'barber'),
    ('BEAUTY & PERSONAL CARE', 'Hair Salons', r'hair|braid|locs|salon'),
    ('BEAUTY & PERSONAL CARE', 'Nail Salons', r'nail'),
    ('BEAUTY & PERSONAL CARE', 'Spas & Skincare', r'spa|skincare|skin care|esthetic|scalp|body care|massage|facial|wax'),
    ('BEAUTY & PERSONAL CARE', 'Tattoo & Piercing', r'tattoo|piercing'),
    ('BEAUTY & PERSONAL CARE', 'Beauty - Other', r'beauty|grooming|lash|brow'),
    # ---- LODGING & HOUSING ----
    ('HOTELS & APARTMENTS', 'Hotels & Lodging', r'hotel|lodg|motel|inn\b|resort|hostel|bed & breakfast'),
    ('HOTELS & APARTMENTS', 'Apartments & Housing', r'housing|apartment|residen'),
    # ---- SERVICES ----
    ('SERVICES & OTHER BUSINESS', 'Health, Wellness & Medical', r'health|wellness|medical|clinic|dental|dentist|chiro|therapy|counsel|pharm|doctor|hospital|optom|veterinar'),
    ('SERVICES & OTHER BUSINESS', 'Finance, Banking & Legal', r'financ|legal|bank|mortgage|atm|law\b|account|tax\b|credit|invest'),
    ('SERVICES & OTHER BUSINESS', 'Insurance', r'insurance'),
    ('SERVICES & OTHER BUSINESS', 'Auto & Vehicle Services', r'auto|car wash|repair.*car|tire|mechanic|oil change|detail'),
    ('SERVICES & OTHER BUSINESS', 'Vehicle & Equipment Rental', r'rental|car rental|truck|van\b'),
    ('SERVICES & OTHER BUSINESS', 'Repair & Alteration Services', r'repair|alteration|shoe shine|key|locksmith|watch repair'),
    ('SERVICES & OTHER BUSINESS', 'Offices & Coworking', r'office|cowork|workspace|tenant'),
    ('SERVICES & OTHER BUSINESS', 'Professional & Contracted Services', r'contracted|services\b|consulting|agency|staffing|security'),
    ('SERVICES & OTHER BUSINESS', 'Education & Schools', r'education|school|university|college|asu|academic|library|student|campus|learning|tutor'),
    ('SERVICES & OTHER BUSINESS', 'Religious & Community', r'religiou|church|community|mosque|synagogue|temple|ministr|worship'),
    ('SERVICES & OTHER BUSINESS', 'Non-Profit & Government', r'non-?profit|government|visitor services|city of|municipal'),
    ('SERVICES & OTHER BUSINESS', 'Photography & Media', r'photograph|media|journalism|studio|film|video|creative|print & creative'),
    ('SERVICES & OTHER BUSINESS', 'Printing, Shipping & Mailbox', r'ship|print|mailbox|notary|courier|postal|ups|fedex|usps|packing|mail\b'),
    ('SERVICES & OTHER BUSINESS', 'Travel & Transportation', r'airport|travel|transport|transit|parking|shuttle|document'),
    ('SERVICES & OTHER BUSINESS', 'Real Estate', r'real estate|realty|propert'),
    ('SERVICES & OTHER BUSINESS', 'Industrial & Manufacturing', r'industrial|manufactur|warehouse|distribut'),
    ('SERVICES & OTHER BUSINESS', 'Other Business', r'.*'),
]

VT_FALLBACK = {
    'restaurant': ('FOOD & DRINK', 'Restaurants - General'),
    'cafe': ('FOOD & DRINK', 'Coffee, Tea & Juice'),
    'bar': ('BARS & NIGHTLIFE', 'Bars, Pubs & Lounges'),
    'beauty': ('BEAUTY & PERSONAL CARE', 'Beauty - Other'),
    'boutique': ('SHOPPING', 'Specialty & Other Retail'),
    'other': ('SERVICES & OTHER BUSINESS', 'Other Business'),
}

SECTION_ORDER = [
    'FOOD & DRINK', 'BARS & NIGHTLIFE', 'SHOPPING', 'THINGS TO DO',
    'BEAUTY & PERSONAL CARE', 'HOTELS & APARTMENTS', 'SERVICES & OTHER BUSINESS',
]

# tokens that are descriptors, not categories
IGNORE = re.compile(r'locally-?owned|operated|24-?hour|historic|\b\d+\b|full bar|hotel restaurant')


def labels_for(category, cuisine, vendor_type):
    text = ' / '.join(t for t in [category or '', cuisine or ''] if t)
    text = text.replace('\ufffd', 'e')  # mojibake -> best-effort ascii
    tokens = [t.strip().lower() for t in re.split(r'/', text) if t.strip()]
    labels = set()
    for tok in tokens:
        if IGNORE.search(tok):
            continue
        for section, label, rx in RULES[:-1]:
            if re.search(rx, tok):
                labels.add((section, label))
    if not labels:
        labels.add(VT_FALLBACK.get(vendor_type or 'other',
                     ('SERVICES & OTHER BUSINESS', 'Other Business')))
    return labels


# ---------- load enrichment ----------
enrich = {}
for fname in ['enriched.json', 'contact_merged.json']:
    p = os.path.join(BASE, 'scripts', 'out', fname)
    if os.path.exists(p):
        for r in json.load(open(p, encoding='utf-8')):
            if r.get('id'):
                cur = enrich.setdefault(r['id'], {})
                if r.get('phone'):
                    cur['phone'] = r['phone']
                if r.get('website'):
                    cur['website'] = r['website']

# ---------- load vendors ----------
conn = psycopg2.connect(DB, connect_timeout=15)
curs = conn.cursor()
curs.execute("""
    SELECT id, name, address, location, city, category, vendor_type, cuisine, phone, website, station
    FROM vendors WHERE status = 'approved'
""")
vendors = curs.fetchall()

by_key = {}
for vid, name, addr, loc, city, cat, vtype, cuisine, phone, web, station in vendors:
    e = enrich.get(vid, {})
    phone = phone or e.get('phone')
    web = web or e.get('website')
    addr_full = (addr or loc or '').strip()
    if city and city.lower() not in addr_full.lower():
        addr_full = (addr_full + ', ' + city).strip(', ')
    key = (norm(name), norm_addr(addr_full))
    labs = labels_for(cat, cuisine, vtype)
    if key in by_key:
        old = by_key[key]
        old['labels'] |= labs
        old['phone'] = old['phone'] or phone
        old['web'] = old['web'] or web
        old['addr'] = old['addr'] or addr_full
        old['station'] = old['station'] or station
        continue
    by_key[key] = dict(name=name, addr=addr_full, phone=phone, web=web,
                       labels=labs, station=station)

# ---------- apartments & hotels ----------
curs.execute("""
    SELECT name, address, city, state, zip, phone, website, listing_type, station
    FROM apartments_hotels
""")
for name, addr, city, state, zipc, phone, web, ltype, station in curs.fetchall():
    parts = [addr, city, (state or '') + (' ' + zipc if zipc else '')]
    addr_full = ', '.join(p.strip() for p in parts if p and p.strip())
    lab = ('HOTELS & APARTMENTS', 'Hotels & Lodging') if ltype == 'hotel' \
        else ('HOTELS & APARTMENTS', 'Apartments & Housing')
    key = ('ah:' + norm(name), norm_addr(addr_full))
    by_key[key] = dict(name=name, addr=addr_full, phone=phone, web=web,
                       labels={lab}, station=station)

# ---------- rail stops in order ----------
curs.execute("""
    SELECT name, line, position FROM stops
    WHERE line IS NOT NULL ORDER BY line, position, name
""")
stop_rows = curs.fetchall()
conn.close()

stop_order = []  # [(line, name)]
for sname, sline, spos in stop_rows:
    stop_order.append((sline, sname))

# ---------- group ----------
groups = {}
uncategorized = []
for v in by_key.values():
    for sec, lab in v['labels']:
        groups.setdefault(sec, {}).setdefault(lab, []).append(v)

print('total unique entries:', len(by_key))
for sec in SECTION_ORDER:
    n = sum(len(v) for v in groups.get(sec, {}).values())
    print(sec, '->', len(groups.get(sec, {})), 'labels,', n, 'listings')

# ---------- build doc ----------
def fmt_phone(phone):
    digits = re.sub(r'\D', '', phone)
    if len(digits) == 10:
        digits = '1' + digits
    display = phone.strip()
    if len(digits) == 11 and digits.startswith('1'):
        display = '(%s) %s-%s' % (digits[1:4], digits[4:7], digits[7:])
    return digits, display

doc = Document()
style = doc.styles['Normal']
style.font.name = 'Calibri'
style.font.size = Pt(11)
doc.add_heading('Light Rail Deals - Business & Spots Directory', level=0)

def block(v):
    p = doc.add_paragraph()
    r = p.add_run(v['name'] or 'Unnamed')
    r.bold = True
    p.paragraph_format.space_after = Pt(0)
    pp = doc.add_paragraph()
    pp.paragraph_format.space_after = Pt(0)
    if v['phone']:
        digits, display = fmt_phone(v['phone'])
        add_hyperlink(pp, 'tel:+' + digits, display)
    else:
        pp.add_run('(phone not found)')
    pa = doc.add_paragraph(v['addr'] or '(address not found)')
    pa.paragraph_format.space_after = Pt(0)
    pw = doc.add_paragraph()
    pw.paragraph_format.space_after = Pt(0)
    if v['web']:
        url = v['web'].strip()
        if not url.lower().startswith(('http://', 'https://')):
            url = 'https://' + url
        add_hyperlink(pw, url, v['web'].strip())
    else:
        pw.add_run('(website not found)')
    doc.add_paragraph()

total = 0
first_sec = True
for sec in SECTION_ORDER:
    if sec not in groups:
        continue
    if not first_sec:
        doc.add_page_break()
    first_sec = False
    doc.add_heading(sec, level=1)
    for lab in sorted(groups[sec]):
        doc.add_heading(lab, level=2)
        for v in sorted(groups[sec][lab], key=lambda x: (x['name'] or '').lower()):
            total += 1
            block(v)

# ---------- part 2: every business listed by stop (rail order) ----------
by_stop = {}
for v in by_key.values():
    if v.get('station'):
        by_stop.setdefault(v['station'], []).append(v)

doc.add_page_break()
doc.add_heading('ALL BUSINESSES BY LIGHT RAIL STOP', level=1)
cur_line = None
stops_used = set()
for sline, sname in stop_order:
    if sname not in by_stop:
        continue
    stops_used.add(sname)
    if sline != cur_line:
        cur_line = sline
        doc.add_heading(sline, level=2)
    doc.add_heading(sname, level=3)
    for v in sorted(by_stop[sname], key=lambda x: (x['name'] or '').lower()):
        total += 1
        block(v)

leftover = [s for s in by_stop if s not in stops_used]
for sname in sorted(leftover):
    doc.add_heading(sname, level=3)
    for v in sorted(by_stop[sname], key=lambda x: (x['name'] or '').lower()):
        total += 1
        block(v)

doc.save(OUT_PATH)
print('wrote', OUT_PATH, '| listing blocks:', total)
