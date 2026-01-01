import SwiftUI
@available(iOS 15.0, *)
@available(iOS 14.0, *)
struct MainTabBar: View {
    
    // Managers for all four tabs
    @StateObject private var doughMathManager = DoughMathManager()
    @StateObject private var fillingThermalsManager = FillingThermalsManager()
    @StateObject private var crispIntegrityManager = CrispIntegrityManager()
    @StateObject private var regionalGeometryManager = RegionalGeometryManager()
    
    var body: some View {
        TabView {
            
            // 1️⃣ Dough Math Tab
            DoughMathListView(manager: doughMathManager)
                .tabItem {
                    Label("Dough Math", systemImage: "triangle")
                }
            
            // 2️⃣ Filling Thermals Tab
            FillingThermalsListView(manager: fillingThermalsManager)
                .tabItem {
                    Label("Thermals", systemImage: "flame")
                }
            
            // 3️⃣ Crisp Integrity Tab
            CrispIntegrityListView(manager: crispIntegrityManager)
                .tabItem {
                    Label("Crisp Lab", systemImage: "aqi.high")
                }
            
            // 4️⃣ Regional Geometry Tab
            RegionalGeometryListView(manager: regionalGeometryManager)
                .tabItem {
                    Label("Geometry", systemImage: "square.stack.3d.down.forward")
                }
        }
    }
}
