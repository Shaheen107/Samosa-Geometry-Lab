
import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct DoughMathAddEditView: View {
    @ObservedObject var manager: DoughMathManager
    @Binding var entryToEdit: DoughMathEntry?
    
    @Environment(\.presentationMode) var presentationMode
    
    // MARK: - State Vars for all model fields
    @State private var hydrationPercent = ""
    @State private var oilPercent = ""
    @State private var flourBlendDescription = ""
    @State private var restingTimeMinutes = ""
    
    @State private var doughThicknessMM = ""
    @State private var foldAngleDegrees = ""
    @State private var crimpStrengthScore = ""
    @State private var seamOverlapMM = ""
    
    @State private var elasticityLevel = "Medium"
    @State private var stretchResistanceScore = ""
    
    @State private var surfacePorosityLevel = "Low"
    @State private var bubbleFormationTendency = ""
    
    @State private var preFryRigidityScore = ""
    @State private var postFryRigidityScore = ""
    
    @State private var doughNotes = ""
    
    // Dropdown Options
    let elasticityOptions = ["Low", "Medium", "High"]
    let porosityOptions = ["Low", "Medium", "High"]
    
    @State private var showAlert = false
    
    var body: some View {
        NavigationView {
            Form {
                
                // Composition
                Section(header: Text("Dough Composition")) {
                    TextField("Hydration %", text: $hydrationPercent)
                        .keyboardType(.decimalPad)
                    TextField("Oil %", text: $oilPercent)
                        .keyboardType(.decimalPad)
                    TextField("Flour Blend Description", text: $flourBlendDescription)
                    TextField("Resting Time (min)", text: $restingTimeMinutes)
                        .keyboardType(.decimalPad)
                }
                
                // Geometry
                Section(header: Text("Geometry & Thickness")) {
                    TextField("Dough Thickness (mm)", text: $doughThicknessMM)
                        .keyboardType(.decimalPad)
                    TextField("Fold Angle (°)", text: $foldAngleDegrees)
                        .keyboardType(.decimalPad)
                    TextField("Crimp Strength Score", text: $crimpStrengthScore)
                        .keyboardType(.decimalPad)
                    TextField("Seam Overlap (mm)", text: $seamOverlapMM)
                        .keyboardType(.decimalPad)
                }
                
                // Elasticity
                Section(header: Text("Elasticity & Stretch")) {
                    Picker("Elasticity", selection: $elasticityLevel) {
                        ForEach(elasticityOptions, id: \.self) { Text($0) }
                    }
                    TextField("Stretch Resistance Score", text: $stretchResistanceScore)
                        .keyboardType(.decimalPad)
                }
                
                // Porosity
                Section(header: Text("Surface & Porosity")) {
                    Picker("Porosity Level", selection: $surfacePorosityLevel) {
                        ForEach(porosityOptions, id: \.self) { Text($0) }
                    }
                    TextField("Bubble Formation Tendency", text: $bubbleFormationTendency)
                }
                
                // Integrity
                Section(header: Text("Structural Integrity")) {
                    TextField("Pre-Fry Rigidity Score", text: $preFryRigidityScore)
                        .keyboardType(.decimalPad)
                    TextField("Post-Fry Rigidity Score", text: $postFryRigidityScore)
                        .keyboardType(.decimalPad)
                }
                
                // Notes
                Section(header: Text("Notes")) {
                    TextField("Dough Notes", text: $doughNotes)
                }
            }
            
            .navigationTitle(entryToEdit == nil ? "Add Dough" : "Edit Dough")
            
            .navigationBarItems(
                leading: Button("Cancel") { presentationMode.wrappedValue.dismiss() },
                trailing: Button("Save") { saveEntry() }
            )
            
            .onAppear(perform: populateData)
            
            .alert(isPresented: $showAlert) {
                Alert(
                    title: Text("Missing Info"),
                    message: Text("Please fill hydration %, thickness, fold angle and notes."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
    
    // MARK: - Populate Data
    private func populateData() {
        guard let entry = entryToEdit else {
            elasticityLevel = elasticityOptions.first!
            surfacePorosityLevel = porosityOptions.first!
            return
        }
        
        hydrationPercent = "\(entry.hydrationPercent)"
        oilPercent = "\(entry.oilPercent)"
        flourBlendDescription = entry.flourBlendDescription
        restingTimeMinutes = "\(entry.restingTimeMinutes)"
        
        doughThicknessMM = "\(entry.doughThicknessMM)"
        foldAngleDegrees = "\(entry.foldAngleDegrees)"
        crimpStrengthScore = "\(entry.crimpStrengthScore)"
        seamOverlapMM = "\(entry.seamOverlapMM)"
        
        elasticityLevel = entry.elasticityLevel
        stretchResistanceScore = "\(entry.stretchResistanceScore)"
        
        surfacePorosityLevel = entry.surfacePorosityLevel
        bubbleFormationTendency = entry.bubbleFormationTendency
        
        preFryRigidityScore = "\(entry.preFryRigidityScore)"
        postFryRigidityScore = "\(entry.postFryRigidityScore)"
        
        doughNotes = entry.doughNotes
    }
    
    // MARK: - Save Entry
    private func saveEntry() {
        
        if hydrationPercent.isEmpty || doughThicknessMM.isEmpty || foldAngleDegrees.isEmpty || doughNotes.isEmpty {
            showAlert = true
            return
        }
        
        let newEntry = DoughMathEntry(
            id: entryToEdit?.id ?? UUID(),
            hydrationPercent: Double(hydrationPercent) ?? 0,
            oilPercent: Double(oilPercent) ?? 0,
            flourBlendDescription: flourBlendDescription,
            restingTimeMinutes: Double(restingTimeMinutes) ?? 0,
            
            doughThicknessMM: Double(doughThicknessMM) ?? 0,
            foldAngleDegrees: Double(foldAngleDegrees) ?? 0,
            crimpStrengthScore: Double(crimpStrengthScore) ?? 0,
            seamOverlapMM: Double(seamOverlapMM) ?? 0,
            
            elasticityLevel: elasticityLevel,
            stretchResistanceScore: Double(stretchResistanceScore) ?? 0,
            
            surfacePorosityLevel: surfacePorosityLevel,
            bubbleFormationTendency: bubbleFormationTendency,
            
            preFryRigidityScore: Double(preFryRigidityScore) ?? 0,
            postFryRigidityScore: Double(postFryRigidityScore) ?? 0,
            
            doughNotes: doughNotes,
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
