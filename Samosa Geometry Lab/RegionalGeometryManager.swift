
import Foundation

class RegionalGeometryManager: ObservableObject {
    @Published private(set) var entries: [RegionalGeometryEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "RegionalGeometryEntries"
    
    init() {
        loadData()
        
        // Load sample entries only if empty
        if entries.isEmpty {
            entries = SampleRegionalGeometryData.initialEntries
        }
    }
    
    // MARK: - CRUD
    
    func add(_ entry: RegionalGeometryEntry) {
        entries.append(entry)
    }
    
    func update(_ entry: RegionalGeometryEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        }
    }
    
    func deleteEntry(_ entry: RegionalGeometryEntry) {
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
            print("❌ Failed to save RegionalGeometryEntry:", error)
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        
        do {
            let decoded = try JSONDecoder().decode([RegionalGeometryEntry].self, from: data)
            entries = decoded
        } catch {
            print("❌ Failed to load RegionalGeometryEntry:", error)
        }
    }
}

struct SampleRegionalGeometryData {
    static let initialEntries: [RegionalGeometryEntry] = [
        
        RegionalGeometryEntry(
            regionName: "Old Delhi – Chandni Chowk",
            culturalStyleName: "Mughlai Crescent Fold",
            historicalBackground: "This fold style emerged during the Mughal era, favoring thick shells for long frying durations in large kadais.",
            originStory: "Traditionally used in royal kitchens due to its stability and resistance to leakage.",
            
            shapeType: "Half-Moon Crescent",
            foldTechniqueName: "Triple Press Crimp",
            typicalFoldAngle: 74.0,
            averageShellThicknessMM: 2.2,
            
            stabilityLevel: "High",
            oilDrainEfficiency: "Moderate",
            crispTexturePattern: "Dense ridges near seam",
            
            heatRetentionPattern: "Slow cooling, retains inner heat strongly",
            mouthfeelProfile: "Heavy bite with rich center softness",
            
            festivalUsage: "Eaten widely during Ramadan street feasts",
            symbolicMeaning: "Represents crescent and celebration",
            
            culturalNotes: "Known for strong structure and deep flavor infusion.",
            createdAt: Date(),
            lastUpdated: Date()
        ),
        
        RegionalGeometryEntry(
            regionName: "Kathmandu Valley",
            culturalStyleName: "Himalayan Tri-Fold",
            historicalBackground: "Developed for cold climates where thicker folds prevent quick heat loss.",
            originStory: "Inspired by mountain dumpling geometry and regional trade-era techniques.",
            
            shapeType: "Angular Tri-Fold",
            foldTechniqueName: "Mountain Pocket Fold",
            typicalFoldAngle: 63.0,
            averageShellThicknessMM: 1.7,
            
            stabilityLevel: "Medium",
            oilDrainEfficiency: "High",
            crispTexturePattern: "Light flake texture",
            
            heatRetentionPattern: "Even warmth with rapid external crisping",
            mouthfeelProfile: "Light shell with airy crunch",
            
            festivalUsage: "Popular during winter fairs and harvest festivals",
            symbolicMeaning: "Symbol of shelter and warmth",
            
            culturalNotes: "Light but strong structure, ideal for veggie fillings.",
            createdAt: Date(),
            lastUpdated: Date()
        )
    ]
}
