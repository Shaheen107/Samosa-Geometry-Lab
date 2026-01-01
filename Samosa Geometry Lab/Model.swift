import Foundation

// ======================================================
// MARK: - 1️⃣ Dough Math Entry (Geometry & Structural Ledger)
// ======================================================

struct DoughMathEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    
    // Dough Composition
    var hydrationPercent: Double
    var oilPercent: Double
    var flourBlendDescription: String
    var restingTimeMinutes: Double
    
    // Geometry & Thickness
    var doughThicknessMM: Double
    var foldAngleDegrees: Double
    var crimpStrengthScore: Double
    var seamOverlapMM: Double
    
    // Elasticity & Stretch
    var elasticityLevel: String
    var stretchResistanceScore: Double
    
    // Surface & Porosity
    var surfacePorosityLevel: String
    var bubbleFormationTendency: String
    
    // Structural Integrity
    var preFryRigidityScore: Double
    var postFryRigidityScore: Double
    
    // Notes
    var doughNotes: String
    var createdAt: Date
    var lastUpdated: Date
}


// ======================================================
// MARK: - 2️⃣ Filling Thermals Entry (Inner Heat & Aroma Engineering)
// ======================================================

struct FillingThermalsEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    
    // Filling Composition
    var fillingType: String
    var densityGPerML: Double
    var moisturePercent: Double
    var spiceStrengthLevel: String
    
    // Thermal Behavior
    var heatDiffusionSpeed: Double
    var heatRetentionMinutes: Double
    var steamPocketCount: Int
    var internalTemperatureC: Double
    
    // Texture & Binding
    var mashCohesionScore: Double
    var chunkDistributionLevel: String
    var oilSeepageResistance: Double
    
    // Aroma Profile
    var aromaReleaseSpeed: String
    var aromaIntensityScore: Double
    
    // Thermal Comfort & Bite
    var biteComfortTemperatureC: Double
    var hotSpotRiskLevel: String
    
    // Notes
    var fillingNotes: String
    var createdAt: Date
    var lastUpdated: Date
}


// ======================================================
// MARK: - 3️⃣ Crisp Integrity Entry (Fry Physics & Breakpoint Science)
// ======================================================

struct CrispIntegrityEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    
    // Fry Conditions
    var oilType: String
    var oilTemperatureC: Double
    var fryTimeSeconds: Double
    var secondFryUsed: Bool
    
    // Shell Physics
    var shellHardnessScore: Double
    var crispDecayMinutes: Double
    var oilAbsorptionIndex: Double
    var surfacePorosityScore: Double
    
    // Breakpoint Simulation
    var predictedBreakPointZone: String
    var firstBiteFractureSpread: String
    var structuralStabilityScore: Double
    
    // Heat-Loss Behavior
    var coolingRatePerMinute: Double
    var postFryMoistureGainPercent: Double
    
    // Sensory Output
    var crunchVolumeDB: Double
    var edgeCrispScore: Double
    var centerShellCrispScore: Double
    
    // Notes
    var crispNotes: String
    var createdAt: Date
    var lastUpdated: Date
}


// ======================================================
// MARK: - 4️⃣ Regional Geometry Entry (Cultural Shapes & Heritage Engineering)
// ======================================================

struct RegionalGeometryEntry: Identifiable, Codable, Equatable {
    var id = UUID()
    
    // Region Identity
    var regionName: String
    var culturalStyleName: String
    var historicalBackground: String
    var originStory: String
    
    // Geometry Profile
    var shapeType: String
    var foldTechniqueName: String
    var typicalFoldAngle: Double
    var averageShellThicknessMM: Double
    
    // Structural Traits
    var stabilityLevel: String
    var oilDrainEfficiency: String
    var crispTexturePattern: String
    
    // Flavor Impacts
    var heatRetentionPattern: String
    var mouthfeelProfile: String
    
    // Cultural Behavior
    var festivalUsage: String
    var symbolicMeaning: String
    
    // Notes
    var culturalNotes: String
    var createdAt: Date
    var lastUpdated: Date
}


import SwiftUI

extension Color {
    init(hex: String) {
        var hexString = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexString = hexString.replacingOccurrences(of: "#", with: "")
        
        var int: UInt64 = 0
        Scanner(string: hexString).scanHexInt64(&int)
        
        let r, g, b: UInt64
        if hexString.count == 6 {
            r = (int & 0xFF0000) >> 16
            g = (int & 0x00FF00) >> 8
            b = (int & 0x0000FF)
        } else {
            r = 0; g = 0; b = 0
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255
        )
    }
}
