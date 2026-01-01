

import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct DoughMathListView: View {
    @ObservedObject var manager: DoughMathManager
    @State private var showAddEdit = false
    @State private var entryToEdit: DoughMathEntry? = nil
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background Gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#0F2027"),
                        Color(hex: "#203A43"),
                        Color(hex: "#2C5364")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                // Empty State
                if manager.entries.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "triangle")
                            .font(.system(size: 60))
                            .foregroundColor(Color(hex: "#ADE8F4"))
                        Text("No Dough Geometry Logged")
                            .foregroundColor(.white.opacity(0.95))
                            .font(.headline)
                        Text("Tap + to begin your first entry")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.subheadline)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.entries) { entry in
                                
                                DoughMathCardView(entry: entry)
                                    .onTapGesture {
                                        entryToEdit = entry
                                        showAddEdit = true
                                    }
                                    .contextMenu {
                                        Button(role: .destructive) {
                                            manager.deleteEntry(entry)
                                        } label: {
                                            Label("Delete", systemImage: "trash")
                                        }
                                    }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 12)
                        .padding(.bottom, 20)
                    }
                }
            }
            
            .navigationTitle("Dough Math")
            
            .navigationBarItems(
                trailing:
                    Button(action: {
                        entryToEdit = nil
                        showAddEdit = true
                    }) {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(hex: "#ADE8F4"),
                                            Color(hex: "#48CAE4")
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .foregroundColor(.white)
                                .font(.system(size: 18, weight: .semibold))
                        }
                    }
            )
            
            .sheet(isPresented: $showAddEdit) {
                DoughMathAddEditView(manager: manager, entryToEdit: $entryToEdit)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

import SwiftUI

struct DoughMathCardView: View {
    let entry: DoughMathEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#112D32"),
                            Color(hex: "#254E58"),
                            Color(hex: "#88BDBC")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: Color.black.opacity(0.25), radius: 8, x: 0, y: 6)
            
            VStack(alignment: .leading, spacing: 10) {
                
                HStack {
                    Text("Hydration: \(Int(entry.hydrationPercent))%")
                        .foregroundColor(.white)
                        .font(.headline)
                    Spacer()
                    Text("Thickness: \(String(format: "%.1f", entry.doughThicknessMM)) mm")
                        .foregroundColor(.white.opacity(0.9))
                        .font(.subheadline)
                }
                
                Text("Fold Angle: \(String(format: "%.0f", entry.foldAngleDegrees))°  ·  Crimp: \(String(format: "%.1f", entry.crimpStrengthScore))")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                
                Text("Elasticity: \(entry.elasticityLevel)  ·  Stretch: \(String(format: "%.1f", entry.stretchResistanceScore))")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.caption)
                
                Text("Porosity: \(entry.surfacePorosityLevel)")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.caption)
                
                Text(entry.doughNotes)
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                    .lineLimit(2)
            }
            .padding(16)
        }
    }
}
