import { BusinessDirectory } from '@/components/BusinessDirectory';

// Shopping — boutiques, retail, services, venues, and other non-food
// businesses along the light rail. Health & Beauty is intentionally separate.
export default function ShoppingScreen() {
  return (
    <BusinessDirectory
      title="Shopping"
      subtitle="Shops and services along the light rail"
      adSlot={4}
      config={{
        layout: 'directory',
        categoryDropdown: 'Shop Type Filter',
        searchHint: 'Try "boutique", "jewelry", or "gifts"',
        vendorTypes: ['boutique', 'other'],
        // Curated category groups in place of raw source-category strings.
        categoryGroups: [
          { label: 'Clothing & Apparel', pattern: /cloth|apparel|fashion|suit|shoe|footwear|wear|boutique/i },
          { label: 'Jewelry & Accessories', pattern: /jewel|eyewear|accessor/i },
          { label: 'Gifts & Specialty', pattern: /gift|specialty|locally|souvenir|florist|craft|stationery/i },
          { label: 'Books, Music & Media', pattern: /book|music|record|comic|movie|piano|media/i },
          { label: 'Home & Décor', pattern: /home|décor|decor|furniture|antique|vintage|interior|fram/i },
          { label: 'Sports & Outdoor', pattern: /sport|golf|outdoor|athletic|running|pro sports/i },
          { label: 'Arts, Culture & Venues', pattern: /art|cultur|museum|theater|theatre|gallery|venue|entertainment|performing|music hall/i },
          { label: 'Services & Professional', pattern: /office|service|finance|legal|bank|photo|contract|auto|print|education|non-?profit|industri|repair|mail|shipping/i },
          { label: 'Grocery, Market & Dining', pattern: /grocery|market|food|convenience|liquor|dining|restaurant/i },
          { label: 'Hotels & Lodging', pattern: /hotel|housing|lodg|inn|resort|motel/i },
          { label: 'Civic & Community', pattern: /religious|church|government|civic|neighborhood/i },
        ],
        // No type dropdown — this page is already scoped to boutiques +
        // other shops; the category dropdown above carries every applicable
        // category instead of a two-way boutique/other split.
        typeOptions: [],
      }}
    />
  );
}
