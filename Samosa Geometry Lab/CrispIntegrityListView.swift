

import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct CrispIntegrityListView: View {
    @ObservedObject var manager: CrispIntegrityManager
    @State private var showAddEdit = false
    @State private var entryToEdit: CrispIntegrityEntry? = nil
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background Gradient
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#1A1A2E"),
                        Color(hex: "#16213E"),
                        Color(hex: "#0F3460")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                if manager.entries.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "waveform")
                            .font(.system(size: 60))
                            .foregroundColor(Color(hex: "#E94560"))
                        
                        Text("No Crisp Data Logged")
                            .foregroundColor(.white.opacity(0.95))
                            .font(.headline)
                        
                        Text("Tap + to add your first measurement")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.subheadline)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 18) {
                            ForEach(manager.entries) { entry in
                                CrispIntegrityCardView(entry: entry)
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
                        .padding(.bottom, 24)
                    }
                }
            }
            
            .navigationTitle("Crisp Integrity")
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
                                            Color(hex: "#E94560"),
                                            Color(hex: "#FF6F91")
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
                CrispIntegrityAddEditView(manager: manager, entryToEdit: $entryToEdit)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

import SwiftUI

struct CrispIntegrityCardView: View {
    let entry: CrispIntegrityEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#222831"),
                            Color(hex: "#393E46"),
                            Color(hex: "#D65A31")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: Color.black.opacity(0.25), radius: 6, x: 0, y: 5)
            
            VStack(alignment: .leading, spacing: 8) {
                
                HStack {
                    Text(entry.oilType)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("\(Int(entry.oilTemperatureC))°C")
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.15))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                        .font(.caption)
                }
                
                Text("Fry Time: \(Int(entry.fryTimeSeconds)) sec | 2nd Fry: \(entry.secondFryUsed ? "Yes" : "No")")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                
                Text("Shell Hardness: \(String(format: "%.1f", entry.shellHardnessScore)) | Decay: \(String(format: "%.1f", entry.crispDecayMinutes)) min")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                
                Text("Break Zone: \(entry.predictedBreakPointZone)")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.caption)
                
                Text("Crunch Volume: \(String(format: "%.1f", entry.crunchVolumeDB)) dB")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                
                Text(entry.crispNotes)
                    .foregroundColor(.white.opacity(0.95))
                    .font(.caption)
                    .lineLimit(2)
            }
            .padding(16)
        }
    }
}
