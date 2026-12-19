import MapKit
import StoreKit
import SwiftUI
import UIKit

// Light Rail Deals App Clip — a single-screen SwiftUI experience. The clip
// target links no React Native runtime, no JS bundle, and no CocoaPods (see
// the clip mods in app.config.js) — that is what keeps it under the ~10 MB
// App Clip size limit for NFC/QR invocation on iOS 16. The screen mirrors
// the app's home tab: hero header with a theme-tinted scrim, a live
// "Along the Light Rail" preview from the public /api/clip-preview endpoint,
// and a "Get the App" button that presents SKOverlay for the full app. The
// filename stays AppDelegate.swift because the sources build phase generated
// by react-native-app-clip compiles a file by that name.

private let apiBase = "https://okbolfpndeakmchpznmt.supabase.co/functions/v1/router"
private let websiteURL = URL(string: "https://lightraildeals.com")!

@main
struct LightRailDealsClipApp: App {
    var body: some Scene {
        WindowGroup {
            // ClipScreen renders the light palette regardless of system mode.
            ClipRootView().preferredColorScheme(.light)
        }
    }
}

// MARK: - Palette (mirrors lib/theme.ts)

private func clipColor(_ hex: String) -> Color {
    let h = hex.hasPrefix("#") ? String(hex.dropFirst()) : hex
    guard h.count == 6 || h.count == 8, let v = UInt64(h, radix: 16) else {
        return Color(.sRGB, red: 0.5, green: 0.5, blue: 0.5, opacity: 1)
    }
    let shift = h.count == 8 ? 24 : 16
    let r = Double((v >> shift) & 0xFF) / 255
    let g = Double((v >> (shift - 8)) & 0xFF) / 255
    let b = Double((v >> (shift - 16)) & 0xFF) / 255
    let a = h.count == 8 ? Double(v & 0xFF) / 255 : 1
    return Color(.sRGB, red: r, green: g, blue: b, opacity: a)
}

private func clipRGB(_ hex: String) -> (Int, Int, Int)? {
    let h = hex.hasPrefix("#") ? String(hex.dropFirst()) : hex
    guard h.count == 6, let value = UInt64(h, radix: 16) else { return nil }
    return (Int((value >> 16) & 0xFF), Int((value >> 8) & 0xFF), Int(value & 0xFF))
}

// Mix one six-digit hex color toward another; amount 0 keeps the input and
// amount 1 returns the target. Used to derive the two companion colors the
// single admin-brand picker does not expose.
private func mixHexColor(_ hex: String, toward target: String, amount: Double) -> String {
    guard let from = clipRGB(hex), let to = clipRGB(target) else { return hex }
    let channels = [from.0, from.1, from.2].enumerated().map { index, channel -> String in
        let targetChannel = [to.0, to.1, to.2][index]
        let mixed = Int((Double(channel) + (Double(targetChannel) - Double(channel)) * amount).rounded())
        return String(format: "%02x", max(0, min(255, mixed)))
    }
    return "#" + channels.joined()
}

private struct ClipPalette {
    var brand: Color
    var brandDark: Color
    var brandSoft: Color
    var ink: Color
    var bg: Color
    var panel: Color
    var border: Color
    var muted: Color
    var subtle: Color
    var radius: CGFloat
    var gradient: [Color]

    static let `default` = ClipPalette(
        brand: clipColor("#0e7490"), brandDark: clipColor("#155e75"), brandSoft: clipColor("#cffafe"),
        ink: clipColor("#1c1917"), bg: clipColor("#fafaf9"), panel: clipColor("#ffffff"),
        border: clipColor("#e7e5e4"), muted: clipColor("#57534e"), subtle: clipColor("#a8a29e"),
        radius: 20, gradient: [clipColor("#0e7490"), clipColor("#ea580c")]
    )

    // The admin console stores one brand color plus a two-stop gradient.
    // Derive the dark/soft companions exactly like the mobile app does.
    static func themed(_ settings: [String: Any]) -> ClipPalette {
        var palette = ClipPalette.default
        if let brand = settings["brand"] as? String, clipRGB(brand) != nil {
            let normalized = brand.hasPrefix("#") ? brand : "#" + brand
            palette.brand = clipColor(normalized)
            palette.brandDark = clipColor(mixHexColor(normalized, toward: "#000000", amount: 0.2))
            palette.brandSoft = clipColor(mixHexColor(normalized, toward: "#ffffff", amount: 0.88))
        }
        if let gradient = settings["primaryGradient"] as? [String], gradient.count >= 2 {
            palette.gradient = [clipColor(gradient[0]), clipColor(gradient[1])]
        }
        // mode:'nba-allstar' swaps the whole palette like the app does — the
        // stored brand/gradient do not apply in All-Star mode.
        if (settings["mode"] as? String) == "nba-allstar" {
            palette.brand = clipColor("#1d1160")
            palette.brandDark = clipColor("#150b47")
            palette.brandSoft = clipColor("#e9e5f8")
            palette.gradient = [clipColor("#1d1160"), clipColor("#e56020")]
        }
        return palette
    }
}

// MARK: - Directory preview

private struct ClipVendor {
    let id: String
    let name: String
    let vendorType: String?
    let station: String?
    let city: String?
    let address: String?
    let deal: String?
    let boosted: Bool
    let latitude: Double?
    let longitude: Double?

    init?(_ json: [String: Any]) {
        guard let name = json["name"] as? String else { return nil }
        if let id = json["id"] as? String {
            self.id = id
        } else if let id = json["id"] as? NSNumber {
            self.id = id.stringValue
        } else {
            return nil
        }
        self.name = name
        vendorType = json["vendorType"] as? String
        station = json["station"] as? String
        city = json["city"] as? String
        address = json["address"] as? String
        deal = json["deal"] as? String
        boosted = (json["boosted"] as? Bool) ?? (json["boosted"] as? NSNumber)?.boolValue ?? false
        latitude = (json["latitude"] as? NSNumber)?.doubleValue
        longitude = (json["longitude"] as? NSNumber)?.doubleValue
    }
}

private struct ClipRow {
    let name: String
    let detail: String
}

private struct ClipSection {
    let title: String
    let icon: String
    let rows: [ClipRow]
}

private struct ClipPin: Identifiable {
    let id: String
    let name: String
    let coordinate: CLLocationCoordinate2D
}

// One section per app directory tab so the clip previews the app's real mix.
// vendorType is canonical in the backend, so matching is exact rather than
// regex over category strings.
private func buildVendorSections(_ vendors: [ClipVendor]) -> [ClipSection] {
    let ranked = vendors.sorted { lhs, rhs in
        if lhs.boosted != rhs.boosted { return lhs.boosted && !rhs.boosted }
        return lhs.name.localizedCaseInsensitiveCompare(rhs.name) == .orderedAscending
    }
    let defs: [(title: String, icon: String, match: (ClipVendor) -> Bool)] = [
        ("Restaurants & Bars", "fork.knife", { ["restaurant", "bar", "cafe"].contains($0.vendorType ?? "") }),
        ("Shopping & Services", "bag.fill", { ["boutique", "other"].contains($0.vendorType ?? "") }),
        ("Health & Beauty", "sparkles", { ($0.vendorType ?? "") == "beauty" }),
    ]
    return defs.compactMap { def in
        var picks = ranked.filter(def.match)
        // Dining + shopping rotate every invocation so repeat scans surface
        // different businesses; the other sections keep boosted-first order.
        if def.title == "Restaurants & Bars" || def.title == "Shopping & Services" {
            picks = picks.shuffled()
        }
        // Keep a 20-row searchable pool per section but render only the
        // first few unless the user searches.
        let rows = picks.prefix(20).map { vendor -> ClipRow in
            let detail = [vendor.deal, vendor.station ?? vendor.city ?? vendor.address]
                .compactMap { $0 }
                .filter { !$0.isEmpty }
                .joined(separator: " · ")
            return ClipRow(name: vendor.name, detail: detail)
        }
        return rows.isEmpty ? nil : ClipSection(title: def.title, icon: def.icon, rows: rows)
    }
}

// Up to eight boosted vendors with coordinates become map pins — all code
// and MapKit, so the map card costs the clip ~zero bytes.
private func buildPins(_ vendors: [ClipVendor]) -> [ClipPin] {
    let withCoords = vendors.filter { $0.latitude != nil && $0.longitude != nil }
    let boosted = withCoords.filter { $0.boosted }
    // When nothing is boosted, pin the 8 spots nearest downtown Phoenix so
    // the map card still renders with real data.
    let picks = boosted.isEmpty
        ? withCoords.sorted {
            let a = $0; let b = $1
            let aDist = pow(a.latitude! - 33.4484, 2) + pow(a.longitude! + 112.074, 2)
            let bDist = pow(b.latitude! - 33.4484, 2) + pow(b.longitude! + 112.074, 2)
            return aDist < bDist
        }.prefix(8)
        : boosted.prefix(8)
    return picks.map {
        ClipPin(
            id: $0.id,
            name: $0.name,
            coordinate: CLLocationCoordinate2D(latitude: $0.latitude!, longitude: $0.longitude!),
        )
    }
}

private func eventRows(from body: Any?) -> [ClipRow] {
    guard let items = body as? [[String: Any]] else { return [] }
    return items.prefix(6).compactMap { item in
        guard let title = item["title"] as? String else { return nil }
        let detail = (item["city"] as? String) ?? (item["pubDate"] as? String) ?? ""
        return ClipRow(name: title, detail: detail)
    }
}

private func stayRows(from body: Any?) -> [ClipRow] {
    guard let items = body as? [[String: Any]] else { return [] }
    return items.prefix(6).compactMap { item in
        guard let name = item["name"] as? String else { return nil }
        let kind = (item["listingType"] as? String) == "hotel" ? "Hotel" : "Apartment"
        let place = (item["station"] as? String) ?? (item["city"] as? String) ?? ""
        return ClipRow(name: name, detail: [kind, place].filter { !$0.isEmpty }.joined(separator: " · "))
    }
}

private func stopRows(from body: Any?) -> [ClipRow] {
    guard let items = body as? [[String: Any]] else { return [] }
    return items.prefix(6).compactMap { item in
        guard let name = item["name"] as? String else { return nil }
        let detail = [(item["line"] as? String), (item["city"] as? String)]
            .compactMap { $0 }
            .joined(separator: " · ")
        return ClipRow(name: name, detail: detail)
    }
}

// MARK: - Fetching

// Plain URLSession callbacks: Swift concurrency would make Xcode embed the
// libswift_Concurrency back-deploy dylib, which is wasted size in a clip.
private func fetchJSON(_ urlString: String, onMain completion: @escaping (Any?) -> Void) {
    guard let url = URL(string: urlString) else {
        DispatchQueue.main.async { completion(nil) }
        return
    }
    var request = URLRequest(url: url)
    request.setValue("application/json", forHTTPHeaderField: "Accept")
    // The app sends cache: 'no-store' for these GETs; this is the equivalent.
    request.cachePolicy = .reloadIgnoringLocalCacheData
    URLSession.shared.dataTask(with: request) { data, _, _ in
        var parsed: Any?
        if let data { parsed = try? JSONSerialization.jsonObject(with: data) }
        DispatchQueue.main.async { completion(parsed) }
    }.resume()
}

// WMO weather codes → SF Symbol. Zero-cost icon set.
private func weatherSymbol(_ code: Int) -> String {
    switch code {
    case 0: return "sun.max.fill"
    case 1, 2: return "cloud.sun.fill"
    case 3: return "cloud.fill"
    case 45, 48: return "cloud.fog.fill"
    case 51...67, 80...82: return "cloud.rain.fill"
    case 71...77: return "cloud.snow.fill"
    case 95...99: return "cloud.bolt.rain.fill"
    default: return "cloud.fill"
    }
}

private struct ClipWeather {
    let temperature: Int
    let symbol: String
}

// Rows for the NBA All-Star section — mirrors the app's All-Star guide tab
// and the clip-worker fallback. Shown first while the theme mode is on.
private let allStarRows: [ClipRow] = [
    ClipRow(name: "NBA All-Star Weekend", detail: "Feb. 19–21 · Downtown Phoenix"),
    ClipRow(name: "NBA All-Star Weekend — final day", detail: "Feb. 28 · Phoenix"),
    ClipRow(name: "Phoenix Suns home games", detail: "NBA · Downtown Phoenix"),
    ClipRow(name: "Ride the rail to the game", detail: "3rd St/Jefferson & Washington stations"),
]

private final class ClipModel: ObservableObject {
    @Published var palette = ClipPalette.default
    // nil = still loading; the row renders skeletons meanwhile.
    @Published var sections: [ClipSection]?
    @Published var vendorCount: Int?
    @Published var pins: [ClipPin] = []
    @Published var weather: ClipWeather?
    private var didLoad = false
    private var nbaAllStar = false
    private var vendorSections: [ClipSection] = []
    private var events: [ClipRow] = []
    private var stays: [ClipRow] = []
    private var stops: [ClipRow] = []

    private func rebuild() {
        // Order: vendor sections first, then Events, Places to Stay, and
        // Rail Stops — mirroring the app's home Explore ordering.
        var result = vendorSections
        if !events.isEmpty { result.append(ClipSection(title: "Events", icon: "calendar", rows: events)) }
        if !stays.isEmpty { result.append(ClipSection(title: "Places to Stay", icon: "bed.double.fill", rows: stays)) }
        if !stops.isEmpty { result.append(ClipSection(title: "Rail Stops", icon: "tram.fill", rows: stops)) }
        // All-Star tab goes first — top of the chip row and the listing.
        if nbaAllStar {
            result.insert(ClipSection(title: "NBA All-Star", icon: "sportscourt.fill", rows: allStarRows), at: 0)
        }
        sections = result
    }

    private func applyVendorRows(_ rows: [[String: Any]], total: Int? = nil) {
        vendorCount = total ?? rows.count
        let vendors = rows.compactMap(ClipVendor.init)
        vendorSections = buildVendorSections(vendors)
        pins = buildPins(vendors)
        rebuild()
    }

    func load() {
        guard !didLoad else { return }
        didLoad = true
        fetchJSON("\(apiBase)/settings/theme") { [weak self] body in
            guard let settings = body as? [String: Any] else { return }
            // Bundled defaults stay in place when the backend is unreachable.
            self?.palette = .themed(settings)
            self?.nbaAllStar = (settings["mode"] as? String) == "nba-allstar"
            self?.rebuild()
        }
        fetchJSON("\(apiBase)/clip-preview") { [weak self] body in
            guard let self else { return }
            let payload = body as? [String: Any]
            let rows = (payload?["vendors"] as? [[String: Any]]) ?? (body as? [[String: Any]]) ?? []
            if rows.isEmpty {
                // Older routers do not know the clip endpoint; keep the clip
                // usable there instead of showing an empty directory.
                fetchJSON("\(apiBase)/vendors") { [weak self] fallbackBody in
                    self?.applyVendorRows((fallbackBody as? [[String: Any]]) ?? [])
                }
                return
            }
            self.applyVendorRows(rows, total: (payload?["total"] as? NSNumber)?.intValue)
        }
        // open-meteo — free, keyless. Hidden entirely when offline.
        fetchJSON("https://api.open-meteo.com/v1/forecast?latitude=33.4484&longitude=-112.0740&current=temperature_2m,weather_code&temperature_unit=fahrenheit") { [weak self] body in
            guard let current = (body as? [String: Any])?["current"] as? [String: Any],
                  let temp = current["temperature_2m"] as? NSNumber else { return }
            let code = (current["weather_code"] as? NSNumber)?.intValue ?? 0
            self?.weather = ClipWeather(temperature: Int(temp.doubleValue.rounded()), symbol: weatherSymbol(code))
        }
        fetchJSON("\(apiBase)/events") { [weak self] body in
            self?.events = eventRows(from: body)
            self?.rebuild()
        }
        fetchJSON("\(apiBase)/apartments") { [weak self] body in
            self?.stays = stayRows(from: body)
            self?.rebuild()
        }
        fetchJSON("\(apiBase)/stops") { [weak self] body in
            self?.stops = stopRows(from: body)
            self?.rebuild()
        }
    }
}

// MARK: - Views

private struct ClipRootView: View {
    @StateObject private var model = ClipModel()
    @State private var showStore = false
    @State private var query = ""
    @State private var selectedSection: String?
    @Environment(\.openURL) private var openURL

    // Rows are filtered client-side: the clip already holds only the small
    // curated preview set it renders, so search stays instant and adds no
    // extra network chatter or dependencies to the size-constrained binary.
    private var visibleSections: [ClipSection]? {
        guard let sections = model.sections else { return nil }
        let needle = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return sections.compactMap { section in
            if let selectedSection, section.title != selectedSection { return nil }
            let rows = needle.isEmpty ? section.rows : section.rows.filter { row in
                row.name.lowercased().contains(needle) || row.detail.lowercased().contains(needle)
            }
            return rows.isEmpty ? nil : ClipSection(title: section.title, icon: section.icon, rows: rows)
        }
    }

    // Collapsed sections preview four rows; an active search shows up to
    // eight matches while still keeping the lightweight UI scannable.
    private func displayRows(for section: ClipSection) -> [ClipRow] {
        Array(section.rows.prefix(query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 4 : 8))
    }

    var body: some View {
        ZStack(alignment: .top) {
            model.palette.bg.ignoresSafeArea()
            ScrollViewReader { proxy in
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 12) {
                        previewNote
                        brandHeader
                        heroCard
                        chipRow(proxy: proxy)
                        searchCard
                        if !model.pins.isEmpty { mapCard }
                        directoryCard
                        ctaCard
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 28)
                    .frame(maxWidth: 420)
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .onAppear {
            model.load()
            // The clip exists to drive installs — present the store card on
            // launch rather than hiding it behind a banner tap.
            showStore = true
        }
        // Presents the parent app's store sheet inside the clip — the App Clip
        // counterpart of react-native-app-clip's displayOverlay().
        .appStoreOverlay(isPresented: $showStore) {
            SKOverlay.AppClipConfiguration(position: .bottom)
        }
    }

    // The clip previews a slice of the app — say so up front and make the
    // limitation impossible to miss.
    private var previewNote: some View {
        HStack(spacing: 10) {
            Image(systemName: "info.circle.fill")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 24, height: 24)
                .background(Circle().fill(model.palette.brand))
            VStack(alignment: .leading, spacing: 3) {
                Text("Preview only — this is a small part of the app")
                    .font(.system(size: 13, weight: .bold))
                    .foregroundStyle(model.palette.brandDark)
                Text("Get the free app for the full directory, maps, events, deals & more.")
                    .font(.system(size: 12))
                    .foregroundStyle(model.palette.ink)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: model.palette.radius - 6, style: .continuous)
                .fill(model.palette.brandSoft)
        )
        .overlay {
            RoundedRectangle(cornerRadius: model.palette.radius - 6, style: .continuous)
                .stroke(model.palette.brand.opacity(0.45), lineWidth: 1)
        }
        .accessibilityElement(children: .combine)
    }

    // Horizontal category chips both filter the listing and scroll to the
    // selected section — the clip-sized counterpart of the app's tab/filter
    // row. Tapping the active chip again clears the filter.
    @ViewBuilder private func chipRow(proxy: ScrollViewProxy) -> some View {
        if let sections = model.sections, sections.count > 1 {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    Button {
                        selectedSection = nil
                    } label: {
                        Label("All", systemImage: "square.grid.2x2")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(selectedSection == nil ? Color.white : model.palette.ink)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(Capsule().fill(selectedSection == nil ? model.palette.brand : model.palette.brandSoft))
                    }
                    .accessibilityLabel("Show all preview sections")

                    ForEach(sections, id: \.title) { section in
                        let active = selectedSection == section.title
                        Button {
                            selectedSection = active ? nil : section.title
                            if !active {
                                withAnimation { proxy.scrollTo(section.title, anchor: .top) }
                            }
                        } label: {
                            Label(section.title, systemImage: section.icon)
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(active ? Color.white : model.palette.ink)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(Capsule().fill(active ? model.palette.brand : model.palette.brandSoft))
                        }
                        .accessibilityHint(active ? "Clears this section filter" : "Filters the preview to this section")
                    }
                }
            }
        }
    }

    // Lightweight interactive preview search. It searches names and details
    // across the same curated rows that are rendered below; the full-app CTA
    // remains visible because the complete directory is intentionally larger
    // than an App Clip should download or display.
    private var searchCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Search the preview")
                .font(.system(size: 17, weight: .bold))
                .foregroundStyle(model.palette.ink)
            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(model.palette.muted)
                TextField("Try pizza, coffee, boutique…", text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .font(.system(size: 15))
                    .foregroundStyle(model.palette.ink)
                if !query.isEmpty {
                    Button {
                        query = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(model.palette.subtle)
                    }
                    .accessibilityLabel("Clear search")
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(model.palette.bg)
            )
            .overlay {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(model.palette.border, lineWidth: 1)
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .fill(model.palette.panel)
        }
        .overlay {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .stroke(model.palette.border, lineWidth: 1)
        }
        .shadow(color: Color(.sRGB, red: 28 / 255, green: 25 / 255, blue: 23 / 255, opacity: 0.08), radius: 30, y: 10)
    }

    // Mini MapKit card — downtown Phoenix with boosted-vendor pins. MapKit
    // is a system framework, so this adds zero to the binary.
    private var mapCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            Label("Downtown Phoenix", systemImage: "mappin.and.ellipse")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(model.palette.ink)
                .padding(.bottom, 10)
            Map(
                coordinateRegion: .constant(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: 33.4484, longitude: -112.074),
                        span: MKCoordinateSpan(latitudeDelta: 0.06, longitudeDelta: 0.06)
                    )
                ),
                interactionModes: [],
                annotationItems: model.pins
            ) { pin in
                MapMarker(coordinate: pin.coordinate, tint: model.palette.brand)
            }
            .frame(height: 170)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .fill(model.palette.panel)
        }
        .overlay {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .stroke(model.palette.border, lineWidth: 1)
        }
        .shadow(color: Color(.sRGB, red: 28 / 255, green: 25 / 255, blue: 23 / 255, opacity: 0.08), radius: 30, y: 10)
    }

    // BrandHeader — rounded logo + app name + tagline on the page
    // background, not overlaid on the hero photo.
    private var brandHeader: some View {
        HStack(spacing: 12) {
            Image("lr-logo")
                .resizable()
                .scaledToFit()
                .frame(width: 44, height: 44)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(model.palette.panel)
                )
                .cornerRadius(12)
            VStack(alignment: .leading, spacing: 2) {
                Text("Light Rail Deals")
                    .font(.system(size: 22, weight: .heavy))
                    .tracking(0.2)
                    .foregroundStyle(model.palette.ink)
                Text("Your guide to the Valley Metro Area")
                    .font(.system(size: 13))
                    .foregroundStyle(model.palette.muted)
            }
            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
    }

    // The app's home-screen hero: the photo is an inset rounded card with
    // bottom-left text. The scrim is anchored to the bottom third only, so
    // the photo and the overlay text are never covered. A live weather chip
    // sits top-right; the image stays static to keep scroll cheap.
    private var heroCard: some View {
        ZStack(alignment: .bottomLeading) {
            Image("clip-hero")
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .clipped()
            LinearGradient(
                colors: [
                    .clear,
                    Color(.sRGB, red: 23 / 255, green: 20 / 255, blue: 18 / 255, opacity: 0.18),
                    model.palette.gradient[0].opacity(0.72),
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            VStack(alignment: .leading, spacing: 2) {
                Text("Ride the Light Rail")
                    .font(.system(size: 20, weight: .heavy))
                    .foregroundStyle(.white)
                    .shadow(color: Color(.sRGB, red: 23 / 255, green: 20 / 255, blue: 18 / 255, opacity: 0.55), radius: 6, y: 1)
                Text(heroSubtitle)
                    .font(.system(size: 13))
                    .foregroundStyle(.white.opacity(0.95))
                    .shadow(color: Color(.sRGB, red: 23 / 255, green: 20 / 255, blue: 18 / 255, opacity: 0.5), radius: 4, y: 1)
            }
            .padding(14)
        }
        .overlay(alignment: .topTrailing) {
            if let weather = model.weather {
                Label("\(weather.temperature)°", systemImage: weather.symbol)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.ultraThinMaterial, in: Capsule())
                    .padding(12)
            }
        }
        .frame(height: 180)
        .clipShape(RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous))
    }

    private var heroSubtitle: String {
        if let count = model.vendorCount, count > 0 {
            return "\(count) deals & spots along the rail"
        }
        return "Deals & spots along the rail"
    }

    // Panel card matching components/Ui.tsx `Card`: white panel, radius,
    // 1 pt border, soft shadow — the listings live inside it.
    private var directoryCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("Along the Light Rail")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(model.palette.ink)
            Text("Live picks from the directory")
                .font(.system(size: 14))
                .foregroundStyle(model.palette.muted)
                .padding(.bottom, 6)
            listings
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .fill(model.palette.panel)
        }
        .overlay {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .stroke(model.palette.border, lineWidth: 1)
        }
        .shadow(color: Color(.sRGB, red: 28 / 255, green: 25 / 255, blue: 23 / 255, opacity: 0.08), radius: 30, y: 10)
    }

    private var ctaCard: some View {
        VStack(spacing: 0) {
            Text("The Valley Metro guide — restaurants, deals, events, hotels, and train times along the light rail, all in one free app.")
                .font(.system(size: 15))
                .lineSpacing(7)
                .foregroundStyle(model.palette.muted)
                .multilineTextAlignment(.center)
                .padding(.bottom, 14)
            Button {
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                showStore = true
            } label: {
                Text("Get the App")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(
                        LinearGradient(
                            colors: model.palette.gradient,
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(16)
            }
            .accessibilityLabel("Get the Light Rail Deals app on the App Store")
            Button { openURL(websiteURL) } label: {
                Text("lightraildeals.com")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(model.palette.brand)
                    .padding(.top, 14)
            }
        }
        .padding(18)
        .background {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .fill(model.palette.panel)
        }
        .overlay {
            RoundedRectangle(cornerRadius: model.palette.radius, style: .continuous)
                .stroke(model.palette.border, lineWidth: 1)
        }
        .shadow(color: Color(.sRGB, red: 28 / 255, green: 25 / 255, blue: 23 / 255, opacity: 0.08), radius: 30, y: 10)
    }

    @ViewBuilder private var listings: some View {
        if let sections = visibleSections {
            if !sections.isEmpty {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(sections, id: \.title) { section in
                        Label(section.title, systemImage: section.icon)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundStyle(model.palette.ink)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(Capsule().fill(model.palette.brandSoft))
                            .padding(.top, 10)
                            .id(section.title)
                        ForEach(Array(displayRows(for: section).enumerated()), id: \.offset) { _, row in
                            HStack(spacing: 8) {
                                Circle()
                                    .fill(model.palette.gradient[0])
                                    .frame(width: 5, height: 5)
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(row.name)
                                        .font(.system(size: 14, weight: .semibold))
                                        .foregroundStyle(model.palette.ink)
                                        .lineLimit(1)
                                    if !row.detail.isEmpty {
                                        Text(row.detail)
                                            .font(.system(size: 12))
                                            .foregroundStyle(model.palette.subtle)
                                            .lineLimit(1)
                                    }
                                }
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.vertical, 7)
                        }
                    }
                    Text("See the full directory of rail-side deals when you get the app")
                        .font(.system(size: 12, weight: .semibold).italic())
                        .foregroundStyle(model.palette.brandDark)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                        .padding(.top, 12)
                }
            } else {
                VStack(spacing: 10) {
                    Text(query.isEmpty && selectedSection == nil ? "Live picks are unavailable right now. Get the app for the full directory." : "No preview listings match those filters.")
                        .font(.system(size: 14))
                        .foregroundStyle(model.palette.muted)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                    if !query.isEmpty || selectedSection != nil {
                        Button {
                            query = ""
                            selectedSection = nil
                        } label: {
                            Text("Clear search and filters")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(model.palette.brand)
                        }
                    }
                }
            }
        } else {
            SkeletonRows()
        }
    }
}

// Shimmer placeholders while the directory loads — feels faster than a
// spinner and costs nothing.
private struct SkeletonRows: View {
    @State private var pulse = false
    var body: some View {
        VStack(spacing: 10) {
            ForEach(0..<4, id: \.self) { i in
                RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .fill(Color(.sRGB, red: 231 / 255, green: 229 / 255, blue: 228 / 255, opacity: 1))
                    .frame(height: 14)
                    .frame(maxWidth: .infinity)
                    .padding(.trailing, [46, 90, 26, 68][i])
            }
        }
        .opacity(pulse ? 0.45 : 1)
        .padding(.vertical, 14)
        .onAppear {
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                pulse = true
            }
        }
    }
}
