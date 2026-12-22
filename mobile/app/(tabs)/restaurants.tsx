import { BusinessDirectory } from '@/components/BusinessDirectory';

// Restaurants & Bars — the dining slice of the old Browse tab. The dining
// types are merged into the cuisine selector, which also accepts the legacy
// ?type= deep links from Browse.
export default function RestaurantsScreen() {
  return (
    <BusinessDirectory
      title="Restaurants & Bars"
      subtitle="Dining and nightlife along the light rail"
      adSlot={2}
      config={{
        layout: 'restaurants',
        vendorTypes: ['restaurant', 'bar', 'cafe'],
        cuisineFilter: true,
        searchHint: 'Try "pizza", "sushi", or "cocktails"',
        typeOptions: [
          { label: 'All', types: null, aliases: ['Bars & Restaurants'] },
          { label: 'Restaurant', types: ['restaurant'] },
          { label: 'Bar', types: ['bar'] },
          { label: 'Cafe', types: ['cafe'] },
        ],
      }}
    />
  );
}
