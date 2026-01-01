

import Foundation

class CrispIntegrityManager: ObservableObject {
    @Published private(set) var entries: [CrispIntegrityEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "CrispIntegrityEntries"
    
    init() {
        loadData()
        
        // Load sample data if empty
        if entries.isEmpty {
            entries = SampleCrispIntegrityData.initialEntries
        }
    }
    
    // MARK: - CRUD
    
    func add(_ entry: CrispIntegrityEntry) {
        entries.append(entry)
    }
    
    func update(_ entry: CrispIntegrityEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        }
    }
    
    func deleteEntry(_ entry: CrispIntegrityEntry) {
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
            print("❌ Failed to save CrispIntegrityEntry: \(error)")
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        
        do {
            let decoded = try JSONDecoder().decode([CrispIntegrityEntry].self, from: data)
            entries = decoded
        } catch {
            print("❌ Failed to load CrispIntegrityEntry: \(error)")
        }
    }
}

struct SampleCrispIntegrityData {
    static let initialEntries: [CrispIntegrityEntry] = [
        
        CrispIntegrityEntry(
            oilType: "Sunflower Oil",
            oilTemperatureC: 182.0,
            fryTimeSeconds: 165.0,
            secondFryUsed: false,
            
            shellHardnessScore: 8.4,
            crispDecayMinutes: 14.0,
            oilAbsorptionIndex: 7.1,
            surfacePorosityScore: 5.8,
            
            predictedBreakPointZone: "Left seam region",
            firstBiteFractureSpread: "Moderate radial cracking",
            structuralStabilityScore: 8.0,
            
            coolingRatePerMinute: 3.6,
            postFryMoistureGainPercent: 4.2,
            
            crunchVolumeDB: 62.0,
            edgeCrispScore: 9.1,
            centerShellCrispScore: 7.8,
            
            crispNotes: "Excellent edge crisp; slight center softness after 10 minutes.",
            createdAt: Date(),
            lastUpdated: Date()
        ),
        
        CrispIntegrityEntry(
            oilType: "Canola Oil",
            oilTemperatureC: 176.0,
            fryTimeSeconds: 190.0,
            secondFryUsed: true,
            
            shellHardnessScore: 9.0,
            crispDecayMinutes: 18.0,
            oilAbsorptionIndex: 6.4,
            surfacePorosityScore: 6.2,
            
            predictedBreakPointZone: "Top central curve",
            firstBiteFractureSpread: "Wide fragmentation pattern",
            structuralStabilityScore: 9.2,
            
            coolingRatePerMinute: 3.1,
            postFryMoistureGainPercent: 3.1,
            
            crunchVolumeDB: 68.5,
            edgeCrispScore: 9.5,
            centerShellCrispScore: 8.3,
            
            crispNotes: "Double fry created superior crisp retention and strong hardness.",
            createdAt: Date(),
            lastUpdated: Date()
        )
    ]
}
