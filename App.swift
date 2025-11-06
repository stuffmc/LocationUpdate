import CoreLocation
import CoreLocationUI
import SwiftUI

@main
struct My: App {
    @AppStorage("latitude") private var latitude: CLLocationDegrees?
    @AppStorage("longitude") private var longitude: CLLocationDegrees?
    @State private var started = false

    var body: some Scene {
        WindowGroup {
            Group {
                if started {
                    Button("Stop Sharing My Location", systemImage: "location.fill") {
                        started = false
                    }
                    .buttonStyle(.borderedProminent)
                } else {
                    LocationButton(.shareMyCurrentLocation) {
                        started = true
                        Task {
                            for try await update in CLLocationUpdate.liveUpdates() {
                                if !started {
                                    break
                                }
                                if let coordinate = update.location?.coordinate {
                                    latitude = coordinate.latitude
                                    longitude = coordinate.longitude
                                }
                            }
                        }
                    }
                }
            }
            .padding()
            if let latitude, let longitude {
                Text(latitude.description)
                Text(longitude.description)
            }
            Spacer()
        }
    }
}
