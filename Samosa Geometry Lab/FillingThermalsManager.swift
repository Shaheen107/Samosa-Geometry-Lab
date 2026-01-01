

import Foundation

class FillingThermalsManager: ObservableObject {
    @Published private(set) var entries: [FillingThermalsEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "FillingThermalsEntries"
    
    init() {
        loadData()
        
        // Load 2 sample entries if empty
        if entries.isEmpty {
            entries = SampleFillingThermalsData.initialEntries
        }
    }
    
    // MARK: - CRUD
    
    func add(_ entry: FillingThermalsEntry) {
        entries.append(entry)
    }
    
    func update(_ entry: FillingThermalsEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        }
    }
    
    func deleteEntry(_ entry: FillingThermalsEntry) {
        entries.removeAll { $0.id == entry.id }
    }
    
    func delete(at offsets: IndexSet) {
        entries.remove(atOffsets: offsets)
    }
    
    // MARK: - Persistence
    
    private func saveData() {
        do {
            let encoded = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(encoded, forKey: storageKey)
        } catch {
            print("❌ Failed to save FillingThermalsEntry:", error)
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        
        do {
            let decoded = try JSONDecoder().decode([FillingThermalsEntry].self, from: data)
            entries = decoded
        } catch {
            print("❌ Failed to load FillingThermalsEntry:", error)
        }
    }
}

struct SampleFillingThermalsData {
    static let initialEntries: [FillingThermalsEntry] = [
        
        FillingThermalsEntry(
            fillingType: "Potato-Pea Masala",
            densityGPerML: 1.12,
            moisturePercent: 68.0,
            spiceStrengthLevel: "Medium",
            
            heatDiffusionSpeed: 3.4,
            heatRetentionMinutes: 14.0,
            steamPocketCount: 5,
            internalTemperatureC: 78.0,
            
            mashCohesionScore: 8.2,
            chunkDistributionLevel: "Balanced",
            oilSeepageResistance: 7.5,
            
            aromaReleaseSpeed: "Fast",
            aromaIntensityScore: 8.8,
            
            biteComfortTemperatureC: 62.0,
            hotSpotRiskLevel: "Moderate",
            
            fillingNotes: "Even heat spread, strong aromatic release, smooth mash texture.",
            createdAt: Date(),
            lastUpdated: Date()
        ),
        
        FillingThermalsEntry(
            fillingType: "Chicken Qeema",
            densityGPerML: 1.30,
            moisturePercent: 54.0,
            spiceStrengthLevel: "High",
            
            heatDiffusionSpeed: 4.1,
            heatRetentionMinutes: 18.0,
            steamPocketCount: 3,
            internalTemperatureC: 84.0,
            
            mashCohesionScore: 6.9,
            chunkDistributionLevel: "Dense",
            oilSeepageResistance: 6.0,
            
            aromaReleaseSpeed: "Slow",
            aromaIntensityScore: 9.3,
            
            biteComfortTemperatureC: 56.0,
            hotSpotRiskLevel: "High",
            
            fillingNotes: "High aroma intensity, slower diffusion, occasional hot spots.",
            createdAt: Date(),
            lastUpdated: Date()
        )
    ]
}
