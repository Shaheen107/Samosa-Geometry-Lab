
import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct FillingThermalsAddEditView: View {
    @ObservedObject var manager: FillingThermalsManager
    @Binding var entryToEdit: FillingThermalsEntry?
    
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - State vars for all fields
    @State private var fillingType = ""
    @State private var densityGPerML = ""
    @State private var moisturePercent = ""
    @State private var spiceStrengthLevel = "Medium"
    
    @State private var heatDiffusionSpeed = ""
    @State private var heatRetentionMinutes = ""
    @State private var steamPocketCount = ""
    @State private var internalTemperatureC = ""
    
    @State private var mashCohesionScore = ""
    @State private var chunkDistributionLevel = "Balanced"
    @State private var oilSeepageResistance = ""
    
    @State private var aromaReleaseSpeed = "Medium"
    @State private var aromaIntensityScore = ""
    
    @State private var biteComfortTemperatureC = ""
    @State private var hotSpotRiskLevel = "Moderate"
    
    @State private var fillingNotes = ""
    
    // Dropdowns
    let spiceOptions = ["Low", "Medium", "High"]
    let chunkOptions = ["Smooth", "Balanced", "Chunky"]
    let aromaSpeedOptions = ["Slow", "Medium", "Fast"]
    let hotSpotOptions = ["Low", "Moderate", "High"]
    
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            Form {
                
                // Basic
                Section(header: Text("Filling Composition")) {
                    TextField("Filling Type", text: $fillingType)
                    TextField("Density (g/mL)", text: $densityGPerML)
                        .keyboardType(.decimalPad)
                    TextField("Moisture %", text: $moisturePercent)
                        .keyboardType(.decimalPad)
                    
                    Picker("Spice Strength", selection: $spiceStrengthLevel) {
                        ForEach(spiceOptions, id: \.self) { Text($0) }
                    }
                }
                
                // Thermal
                Section(header: Text("Thermal Behavior")) {
                    TextField("Heat Diffusion Speed", text: $heatDiffusionSpeed)
                        .keyboardType(.decimalPad)
                    TextField("Heat Retention (min)", text: $heatRetentionMinutes)
                        .keyboardType(.decimalPad)
                    TextField("Steam Pocket Count", text: $steamPocketCount)
                        .keyboardType(.numberPad)
                    TextField("Internal Temperature °C", text: $internalTemperatureC)
                        .keyboardType(.decimalPad)
                }
                
                // Texture
                Section(header: Text("Texture & Binding")) {
                    TextField("Mash Cohesion Score", text: $mashCohesionScore)
                        .keyboardType(.decimalPad)
                    
                    Picker("Chunk Distribution", selection: $chunkDistributionLevel) {
                        ForEach(chunkOptions, id: \.self) { Text($0) }
                    }
                    
                    TextField("Oil Seepage Resistance", text: $oilSeepageResistance)
                        .keyboardType(.decimalPad)
                }
                
                // Aroma
                Section(header: Text("Aroma Profile")) {
                    Picker("Aroma Release Speed", selection: $aromaReleaseSpeed) {
                        ForEach(aromaSpeedOptions, id: \.self) { Text($0) }
                    }
                    TextField("Aroma Intensity Score", text: $aromaIntensityScore)
                        .keyboardType(.decimalPad)
                }
                
                // Comfort
                Section(header: Text("Bite Comfort & Hotspots")) {
                    TextField("Bite Comfort Temp °C", text: $biteComfortTemperatureC)
                        .keyboardType(.decimalPad)
                    
                    Picker("Hot Spot Risk", selection: $hotSpotRiskLevel) {
                        ForEach(hotSpotOptions, id: \.self) { Text($0) }
                    }
                }
                
                // Notes
                Section(header: Text("Notes")) {
                    TextField("Filling Notes", text: $fillingNotes)
                }
            }
            
            .navigationTitle(entryToEdit == nil ? "Add Filling" : "Edit Filling")
            
            .navigationBarItems(
                leading: Button("Cancel") { presentationMode.wrappedValue.dismiss() },
                trailing: Button("Save") { saveEntry() }
            )
            
            .onAppear(perform: populateData)
            
            .alert(isPresented: $showAlert) {
                Alert(title: Text("Missing Info"),
                      message: Text(alertMessage),
                      dismissButton: .default(Text("OK")))
            }
        }
    }
    
    // MARK: - Populate
    private func populateData() {
        guard let e = entryToEdit else {
            spiceStrengthLevel = spiceOptions.first!
            chunkDistributionLevel = chunkOptions.first!
            aromaReleaseSpeed = aromaSpeedOptions.first!
            hotSpotRiskLevel = hotSpotOptions.first!
            return
        }
        
        fillingType = e.fillingType
        densityGPerML = "\(e.densityGPerML)"
        moisturePercent = "\(e.moisturePercent)"
        spiceStrengthLevel = e.spiceStrengthLevel
        
        heatDiffusionSpeed = "\(e.heatDiffusionSpeed)"
        heatRetentionMinutes = "\(e.heatRetentionMinutes)"
        steamPocketCount = "\(e.steamPocketCount)"
        internalTemperatureC = "\(e.internalTemperatureC)"
        
        mashCohesionScore = "\(e.mashCohesionScore)"
        chunkDistributionLevel = e.chunkDistributionLevel
        oilSeepageResistance = "\(e.oilSeepageResistance)"
        
        aromaReleaseSpeed = e.aromaReleaseSpeed
        aromaIntensityScore = "\(e.aromaIntensityScore)"
        
        biteComfortTemperatureC = "\(e.biteComfortTemperatureC)"
        hotSpotRiskLevel = e.hotSpotRiskLevel
        
        fillingNotes = e.fillingNotes
    }
    
    // MARK: - Save
    private func saveEntry() {
        
        if fillingType.isEmpty || densityGPerML.isEmpty {
            alertMessage = "Filling type and density are required."
            showAlert = true
            return
        }
        
        let newEntry = FillingThermalsEntry(
            id: entryToEdit?.id ?? UUID(),
            
            fillingType: fillingType,
            densityGPerML: Double(densityGPerML) ?? 0,
            moisturePercent: Double(moisturePercent) ?? 0,
            spiceStrengthLevel: spiceStrengthLevel,
            
            heatDiffusionSpeed: Double(heatDiffusionSpeed) ?? 0,
            heatRetentionMinutes: Double(heatRetentionMinutes) ?? 0,
            steamPocketCount: Int(steamPocketCount) ?? 0,
            internalTemperatureC: Double(internalTemperatureC) ?? 0,
            
            mashCohesionScore: Double(mashCohesionScore) ?? 0,
            chunkDistributionLevel: chunkDistributionLevel,
            oilSeepageResistance: Double(oilSeepageResistance) ?? 0,
            
            aromaReleaseSpeed: aromaReleaseSpeed,
            aromaIntensityScore: Double(aromaIntensityScore) ?? 0,
            
            biteComfortTemperatureC: Double(biteComfortTemperatureC) ?? 0,
            hotSpotRiskLevel: hotSpotRiskLevel,
            
            fillingNotes: fillingNotes,
            createdAt: entryToEdit?.createdAt ?? Date(),
            lastUpdated: Date()
        )
        
        if entryToEdit == nil {
            manager.add(newEntry)
        } else {
            manager.update(newEntry)
        }
        
        presentationMode.wrappedValue.dismiss()
    }
}
