

import Foundation

class DoughMathManager: ObservableObject {
    @Published private(set) var entries: [DoughMathEntry] = [] {
        didSet { saveData() }
    }
    
    private let storageKey = "DoughMathEntries"
    
    init() {
        loadData()
        
        // Load sample data if no saved entries
        if entries.isEmpty {
            entries = SampleDoughMathData.initialEntries
        }
    }
    
    // MARK: - CRUD
    
    func add(_ entry: DoughMathEntry) {
        entries.append(entry)
    }
    
    func update(_ entry: DoughMathEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        }
    }
    
    func deleteEntry(_ entry: DoughMathEntry) {
        entries.removeAll { $0.id == entry.id }
    }
    
    func delete(at offsets: IndexSet) {
        entries.remove(atOffsets: offsets)
    }
    
    // MARK: - Persistence
    
    private func saveData() {
        do {
            let data = try JSONEncoder().encode(entries)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("❌ Failed to save DoughMathEntry: \(error)")
        }
    }
    
    private func loadData() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        
        do {
            let decoded = try JSONDecoder().decode([DoughMathEntry].self, from: data)
            entries = decoded
        } catch {
            print("❌ Failed to load DoughMathEntry: \(error)")
        }
    }
}

struct SampleDoughMathData {
    static let initialEntries: [DoughMathEntry] = [
        
        DoughMathEntry(
            hydrationPercent: 42.0,
            oilPercent: 8.0,
            flourBlendDescription: "80% wheat flour, 20% semolina",
            restingTimeMinutes: 18.0,
            
            doughThicknessMM: 1.6,
            foldAngleDegrees: 58.0,
            crimpStrengthScore: 8.4,
            seamOverlapMM: 7.0,
            
            elasticityLevel: "Medium",
            stretchResistanceScore: 6.8,
            
            surfacePorosityLevel: "Low",
            bubbleFormationTendency: "Light micro-bubbles during fry",
            
            preFryRigidityScore: 7.2,
            postFryRigidityScore: 8.9,
            
            doughNotes: "Balanced dough; strong seam retention and crisp shell.",
            createdAt: Date(),
            lastUpdated: Date()
        ),
        
        DoughMathEntry(
            hydrationPercent: 46.0,
            oilPercent: 10.0,
            flourBlendDescription: "70% wheat, 20% atta, 10% rice flour",
            restingTimeMinutes: 22.0,
            
            doughThicknessMM: 1.9,
            foldAngleDegrees: 63.0,
            crimpStrengthScore: 7.1,
            seamOverlapMM: 6.0,
            
            elasticityLevel: "High",
            stretchResistanceScore: 8.0,
            
            surfacePorosityLevel: "Medium",
            bubbleFormationTendency: "Moderate bubbling during fry",
            
            preFryRigidityScore: 6.5,
            postFryRigidityScore: 8.1,
            
            doughNotes: "More elastic dough; thicker shell with slower crisp decay.",
            createdAt: Date(),
            lastUpdated: Date()
        )
    ]
}
