

import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct CrispIntegrityAddEditView: View {
    @ObservedObject var manager: CrispIntegrityManager
    @Binding var entryToEdit: CrispIntegrityEntry?
    
    @Environment(\.presentationMode) var presentationMode
    
    // Fry Conditions
    @State private var oilType = ""
    @State private var oilTemperatureC = ""
    @State private var fryTimeSeconds = ""
    @State private var secondFryUsed = "No"
    
    // Shell Physics
    @State private var shellHardnessScore = ""
    @State private var crispDecayMinutes = ""
    @State private var oilAbsorptionIndex = ""
    @State private var surfacePorosityScore = ""
    
    // Breakpoint
    @State private var predictedBreakPointZone = "Top Curve"
    @State private var firstBiteFractureSpread = ""
    @State private var structuralStabilityScore = ""
    
    // Heat Loss
    @State private var coolingRatePerMinute = ""
    @State private var postFryMoistureGainPercent = ""
    
    // Sensory
    @State private var crunchVolumeDB = ""
    @State private var edgeCrispScore = ""
    @State private var centerShellCrispScore = ""
    
    // Notes
    @State private var crispNotes = ""
    
    // Dropdowns
    let yesNoOptions = ["Yes", "No"]
    let breakZones = ["Top Curve", "Left Seam", "Right Seam", "Base Edge", "Random Crack"]
    
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            Form {
                // Fry
                Section(header: Text("Fry Conditions")) {
                    TextField("Oil Type", text: $oilType)
                    TextField("Oil Temperature °C", text: $oilTemperatureC)
                        .keyboardType(.decimalPad)
                    TextField("Fry Time (sec)", text: $fryTimeSeconds)
                        .keyboardType(.numberPad)
                    
                    Picker("Second Fry", selection: $secondFryUsed) {
                        ForEach(yesNoOptions, id: \.self) { Text($0) }
                    }
                }
                
                // Physics
                Section(header: Text("Shell Physics")) {
                    TextField("Shell Hardness Score", text: $shellHardnessScore)
                        .keyboardType(.decimalPad)
                    TextField("Crisp Decay (min)", text: $crispDecayMinutes)
                        .keyboardType(.decimalPad)
                    TextField("Oil Absorption Index", text: $oilAbsorptionIndex)
                        .keyboardType(.decimalPad)
                    TextField("Surface Porosity Score", text: $surfacePorosityScore)
                        .keyboardType(.decimalPad)
                }
                
                // Break Simulation
                Section(header: Text("Breakpoint Simulation")) {
                    Picker("Break Zone", selection: $predictedBreakPointZone) {
                        ForEach(breakZones, id: \.self) { Text($0) }
                    }
                    TextField("Fracture Spread Pattern", text: $firstBiteFractureSpread)
                    TextField("Structural Stability Score", text: $structuralStabilityScore)
                        .keyboardType(.decimalPad)
                }
                
                // Heat Loss
                Section(header: Text("Heat-Loss Behavior")) {
                    TextField("Cooling Rate/min", text: $coolingRatePerMinute)
                        .keyboardType(.decimalPad)
                    TextField("Post-Fry Moisture Gain %", text: $postFryMoistureGainPercent)
                        .keyboardType(.decimalPad)
                }
                
                // Sensory
                Section(header: Text("Sensory Output")) {
                    TextField("Crunch Volume (dB)", text: $crunchVolumeDB)
                        .keyboardType(.decimalPad)
                    TextField("Edge Crisp Score", text: $edgeCrispScore)
                        .keyboardType(.decimalPad)
                    TextField("Center Crisp Score", text: $centerShellCrispScore)
                        .keyboardType(.decimalPad)
                }
                
                // Notes
                Section(header: Text("Notes")) {
                    TextField("Crisp Notes", text: $crispNotes)
                }
            }
            
            .navigationTitle(entryToEdit == nil ? "Add Crisp Integrity" : "Edit Crisp Integrity")
            
            .navigationBarItems(
                leading: Button("Cancel") { presentationMode.wrappedValue.dismiss() },
                trailing: Button("Save") { saveEntry() }
            )
            
            .onAppear(perform: populateData)
            
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Missing Info"),
                    message: Text(alertMessage),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
    
    // Populate for edit mode
    private func populateData() {
        guard let e = entryToEdit else {
            secondFryUsed = yesNoOptions.last!
            predictedBreakPointZone = breakZones.first!
            return
        }
        
        oilType = e.oilType
        oilTemperatureC = "\(e.oilTemperatureC)"
        fryTimeSeconds = "\(e.fryTimeSeconds)"
        secondFryUsed = e.secondFryUsed ? "Yes" : "No"
        
        shellHardnessScore = "\(e.shellHardnessScore)"
        crispDecayMinutes = "\(e.crispDecayMinutes)"
        oilAbsorptionIndex = "\(e.oilAbsorptionIndex)"
        surfacePorosityScore = "\(e.surfacePorosityScore)"
        
        predictedBreakPointZone = e.predictedBreakPointZone
        firstBiteFractureSpread = e.firstBiteFractureSpread
        structuralStabilityScore = "\(e.structuralStabilityScore)"
        
        coolingRatePerMinute = "\(e.coolingRatePerMinute)"
        postFryMoistureGainPercent = "\(e.postFryMoistureGainPercent)"
        
        crunchVolumeDB = "\(e.crunchVolumeDB)"
        edgeCrispScore = "\(e.edgeCrispScore)"
        centerShellCrispScore = "\(e.centerShellCrispScore)"
        
        crispNotes = e.crispNotes
    }
    
    // Save Entry
    private func saveEntry() {
        
        if oilType.isEmpty || oilTemperatureC.isEmpty {
            alertMessage = "Oil type and temperature are required."
            showAlert = true
            return
        }
        
        let newEntry = CrispIntegrityEntry(
            id: entryToEdit?.id ?? UUID(),
            oilType: oilType,
            oilTemperatureC: Double(oilTemperatureC) ?? 0,
            fryTimeSeconds: Double(fryTimeSeconds) ?? 0,
            secondFryUsed: (secondFryUsed == "Yes"),
            
            shellHardnessScore: Double(shellHardnessScore) ?? 0,
            crispDecayMinutes: Double(crispDecayMinutes) ?? 0,
            oilAbsorptionIndex: Double(oilAbsorptionIndex) ?? 0,
            surfacePorosityScore: Double(surfacePorosityScore) ?? 0,
            
            predictedBreakPointZone: predictedBreakPointZone,
            firstBiteFractureSpread: firstBiteFractureSpread,
            structuralStabilityScore: Double(structuralStabilityScore) ?? 0,
            
            coolingRatePerMinute: Double(coolingRatePerMinute) ?? 0,
            postFryMoistureGainPercent: Double(postFryMoistureGainPercent) ?? 0,
            
            crunchVolumeDB: Double(crunchVolumeDB) ?? 0,
            edgeCrispScore: Double(edgeCrispScore) ?? 0,
            centerShellCrispScore: Double(centerShellCrispScore) ?? 0,
            
            crispNotes: crispNotes,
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
