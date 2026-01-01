

import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct RegionalGeometryAddEditView: View {
    
    @ObservedObject var manager: RegionalGeometryManager
    @Binding var entryToEdit: RegionalGeometryEntry?
    
    @Environment(\.presentationMode) var presentationMode
    
    // Fields
    @State private var regionName = ""
    @State private var culturalStyleName = ""
    @State private var historicalBackground = ""
    @State private var originStory = ""
    
    @State private var shapeType = "Half-Moon"
    @State private var foldTechniqueName = ""
    @State private var typicalFoldAngle = ""
    @State private var averageShellThicknessMM = ""
    
    @State private var stabilityLevel = ""
    @State private var oilDrainEfficiency = ""
    @State private var crispTexturePattern = ""
    
    @State private var heatRetentionPattern = ""
    @State private var mouthfeelProfile = ""
    
    @State private var festivalUsage = ""
    @State private var symbolicMeaning = ""
    
    @State private var culturalNotes = ""
    
    // Dropdowns
    let shapeOptions = ["Half-Moon", "Tri-Fold", "Angular Fold", "Pocket Fold", "Mountain Fold"]
    
    @State private var showAlert = false
    @State private var alertMessage = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Region Identity")) {
                    TextField("Region Name", text: $regionName)
                    TextField("Cultural Style Name", text: $culturalStyleName)
                    TextField("Historical Background", text: $historicalBackground)
                    TextField("Origin Story", text: $originStory)
                }
                
                Section(header: Text("Geometry Profile")) {
                    Picker("Shape Type", selection: $shapeType) {
                        ForEach(shapeOptions, id: \.self) { Text($0) }
                    }
                    
                    TextField("Fold Technique Name", text: $foldTechniqueName)
                    TextField("Typical Fold Angle °", text: $typicalFoldAngle)
                        .keyboardType(.decimalPad)
                    TextField("Shell Thickness (mm)", text: $averageShellThicknessMM)
                        .keyboardType(.decimalPad)
                }
                
                Section(header: Text("Structural Traits")) {
                    TextField("Stability Level", text: $stabilityLevel)
                    TextField("Oil Drain Efficiency", text: $oilDrainEfficiency)
                    TextField("Crisp Texture Pattern", text: $crispTexturePattern)
                }
                
                Section(header: Text("Flavor Impacts")) {
                    TextField("Heat Retention Pattern", text: $heatRetentionPattern)
                    TextField("Mouthfeel Profile", text: $mouthfeelProfile)
                }
                
                Section(header: Text("Cultural Behavior")) {
                    TextField("Festival Usage", text: $festivalUsage)
                    TextField("Symbolic Meaning", text: $symbolicMeaning)
                }
                
                Section(header: Text("Notes")) {
                    TextField("Cultural Notes", text: $culturalNotes)
                }
            }
            
            .navigationTitle(entryToEdit == nil ? "Add Regional Geometry" : "Edit Regional Geometry")
            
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
    
    // Populate in Edit Mode
    private func populateData() {
        guard let e = entryToEdit else { return }
        
        regionName = e.regionName
        culturalStyleName = e.culturalStyleName
        historicalBackground = e.historicalBackground
        originStory = e.originStory
        
        shapeType = e.shapeType
        foldTechniqueName = e.foldTechniqueName
        typicalFoldAngle = "\(e.typicalFoldAngle)"
        averageShellThicknessMM = "\(e.averageShellThicknessMM)"
        
        stabilityLevel = e.stabilityLevel
        oilDrainEfficiency = e.oilDrainEfficiency
        crispTexturePattern = e.crispTexturePattern
        
        heatRetentionPattern = e.heatRetentionPattern
        mouthfeelProfile = e.mouthfeelProfile
        
        festivalUsage = e.festivalUsage
        symbolicMeaning = e.symbolicMeaning
        
        culturalNotes = e.culturalNotes
    }
    
    // Save Entry
    private func saveEntry() {
        
        if regionName.isEmpty {
            alertMessage = "Region name is required."
            showAlert = true
            return
        }
        
        let newEntry = RegionalGeometryEntry(
            id: entryToEdit?.id ?? UUID(),
            
            regionName: regionName,
            culturalStyleName: culturalStyleName,
            historicalBackground: historicalBackground,
            originStory: originStory,
            
            shapeType: shapeType,
            foldTechniqueName: foldTechniqueName,
            typicalFoldAngle: Double(typicalFoldAngle) ?? 0,
            averageShellThicknessMM: Double(averageShellThicknessMM) ?? 0,
            
            stabilityLevel: stabilityLevel,
            oilDrainEfficiency: oilDrainEfficiency,
            crispTexturePattern: crispTexturePattern,
            
            heatRetentionPattern: heatRetentionPattern,
            mouthfeelProfile: mouthfeelProfile,
            
            festivalUsage: festivalUsage,
            symbolicMeaning: symbolicMeaning,
            
            culturalNotes: culturalNotes,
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
