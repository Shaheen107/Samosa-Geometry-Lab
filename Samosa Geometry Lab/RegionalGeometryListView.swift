
import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct RegionalGeometryListView: View {
    @ObservedObject var manager: RegionalGeometryManager
    @State private var showAddEdit = false
    @State private var entryToEdit: RegionalGeometryEntry? = nil
    
    var body: some View {
        NavigationView {
            ZStack {
                // Background
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "#2C3639"),
                        Color(hex: "#3F4E4F"),
                        Color(hex: "#A27B5C")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                if manager.entries.isEmpty {
                    VStack(spacing: 14) {
                        Image(systemName: "triangleshape.fill")
                            .font(.system(size: 60))
                            .foregroundColor(Color(hex: "#DCD7C9"))
                        
                        Text("No Regional Records")
                            .foregroundColor(.white.opacity(0.95))
                            .font(.headline)
                        
                        Text("Tap + to add your first cultural geometry entry")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.subheadline)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 20) {
                            ForEach(manager.entries) { entry in
                                RegionalGeometryCardView(entry: entry)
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
                        .padding(.vertical, 20)
                    }
                }
            }
            
            .navigationTitle("Regional Geometry")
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
                                            Color(hex: "#A27B5C"),
                                            Color(hex: "#DCD7C9")
                                        ]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .foregroundColor(.black)
                                .font(.system(size: 18, weight: .bold))
                        }
                    }
            )
            .sheet(isPresented: $showAddEdit) {
                RegionalGeometryAddEditView(manager: manager, entryToEdit: $entryToEdit)
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

import SwiftUI

struct RegionalGeometryCardView: View {
    let entry: RegionalGeometryEntry
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "#3F4E4F"),
                            Color(hex: "#2C3639"),
                            Color(hex: "#A27B5C")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: Color.black.opacity(0.25), radius: 6, x: 0, y: 4)
            
            VStack(alignment: .leading, spacing: 8) {
                
                HStack {
                    Text(entry.regionName)
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text(entry.shapeType)
                        .font(.caption)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(8)
                        .foregroundColor(.white)
                }
                
                Text("Cultural Style: \(entry.culturalStyleName)")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                
                Text("Fold: \(entry.foldTechniqueName) | \(String(format: "%.1f", entry.typicalFoldAngle))°")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.caption)
                
                Text("Thickness: \(String(format: "%.1f", entry.averageShellThicknessMM)) mm")
                    .foregroundColor(.white.opacity(0.85))
                    .font(.caption)
                
                Text("Festival Usage: \(entry.festivalUsage)")
                    .foregroundColor(.white.opacity(0.9))
                    .font(.caption)
                
                Text(entry.culturalNotes)
                    .foregroundColor(.white.opacity(0.95))
                    .font(.caption)
                    .lineLimit(2)
            }
            .padding(16)
        }
    }
}
