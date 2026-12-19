import { BusinessDirectory } from '@/components/BusinessDirectory';

// Health & Beauty — salons, barbers, pharmacies, spas, urgent care, fitness,
// and wellness businesses along the light rail.
export default function BeautyScreen() {
  return (
    <BusinessDirectory
      title="Health & Beauty"
      subtitle="Beauty, health, and wellness along the light rail"
      adSlot={5}
      config={{
        vendorTypes: ['beauty'],
        typeOptions: [],
        layout: 'directory',
        categoryDropdown: 'Health & Beauty Filter',
        searchHint: 'Try "salon", "barber", or "pharmacy"',
        // Curated category groups in place of raw source-category strings.
        categoryGroups: [
          { label: 'Barbers & Grooming', pattern: /barber|grooming/i },
          { label: 'Hair, Braids & Salons', pattern: /hair|braid|locs|salon|scalp/i },
          { label: 'Nails', pattern: /nail|manicure|pedicure/i },
          { label: 'Spa, Skin & Wellness', pattern: /spa|skin|esthetic|cosmetic|wellness|massage|beauty/i },
          { label: 'Tattoo & Piercing', pattern: /tattoo|piercing/i },
          { label: 'Fitness & Recreation', pattern: /ymca|fitness|gym|yoga|recreation|pilates|crossfit/i },
          { label: 'Pharmacy', pattern: /pharmacy|drugstore/i },
          { label: 'Medical & Clinics', pattern: /medical|clinic|optical|dental|urgent|health|physician|chiro/i },
        ],
      }}
    />
  );
}
