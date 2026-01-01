
import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct FillingThermalsListView: View {
    @ObservedObject var manager: FillingThermalsManager
    @State private var showAddEdit = false
    @State private var entryToEdit: FillingThermalsEntry? = nil
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#1B1B2F"),
                        Color(hex: "#162447"),
                        Color(hex: "#1F4068")
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                if manager.entries.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "flame")
                            .font(.system(size: 60))
                            .foregroundColor(Color(hex: "#E43F5A"))
                        
                        Text("No Filling Thermals Logged")
                            .foregroundColor(.white.opacity(0.95))
                            .font(.headline)
                        
                        Text("Tap + to add your first entry")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.subheadline)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.entries) { entry in
                                FillingThermalsCardView(entry: entry)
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
            
            .navigationTitle("Filling Thermals")
            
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
                                            Color(hex: "#E43F5A"),
                                            Color(hex: "#FF847C")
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
                FillingThermalsAddEditView(manager: manager, entryToEdit: $entryToEdit)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}


import SwiftUI

struct FillingThermalsCardView: View {
    let entry: FillingThermalsEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#222831"),
                            Color(hex: "#393E46"),
                            Color(hex: "#FD7014")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: Color.black.opacity(0.25), radius: 6, x: 0, y: 5)
            
            VStack(alignment: .leading, spacing: 8) {
                
                HStack {
                    Text(entry.fillingType)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("\(String(format: "%.1f", entry.internalTemperatureC))°C")
                        .foregroundColor(.white.opacity(0.9))
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Color.white.opacity(0.15))
                        .cornerRadius(6)
                }
                
                Text("Density: \(String(format: "%.2f", entry.densityGPerML)) g/mL")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.9))
                
                Text("Moisture: \(String(format: "%.0f", entry.moisturePercent))%  ·  Heat Diffusion: \(String(format: "%.1f", entry.heatDiffusionSpeed))")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.85))
                
                Text("Aroma: \(entry.aromaReleaseSpeed)  ·  Intensity: \(String(format: "%.1f", entry.aromaIntensityScore))")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.85))
                
                Text(entry.fillingNotes)
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.95))
                    .lineLimit(2)
            }
            .padding(16)
        }
    }
}
