import Foundation

public enum CommonText {
    public static let bundleIdentifier = "com.chairulamri.MejaKota.Common"
    public static let loadingRestaurants = "loading_restaurants"
    public static let retry = "retry"
    public static let cityUnavailable = "city_unavailable"
    public static let ratingUnavailable = "rating_unavailable"
    public static let restaurantLoadFailed = "restaurant_load_failed"
    public static let favoriteLoadFailed = "favorite_load_failed"
    public static let favoriteRemoveFailed = "favorite_remove_failed"
    public static let detailLoadFailed = "detail_load_failed"

    public static var resourceBundle: Bundle {
        bundle(identifier: bundleIdentifier, callerBundle: .main)
    }

    static func bundle(identifier: String, callerBundle: Bundle) -> Bundle {
        if let identified = Bundle(identifier: identifier), containsStringCatalog(identified) {
            return identified
        }
        if containsStringCatalog(Bundle.module) {
            return Bundle.module
        }
        return callerBundle
    }

    private static func containsStringCatalog(_ bundle: Bundle) -> Bool {
        bundle.path(forResource: "id", ofType: "lproj") != nil
            || bundle.path(forResource: "en", ofType: "lproj") != nil
    }
}

public extension String {
    func localized(
        identifier: String = CommonText.bundleIdentifier,
        callerBundle: Bundle = .main
    ) -> String {
        let bundle = CommonText.bundle(identifier: identifier, callerBundle: callerBundle)
        let value = bundle.localizedString(forKey: self, value: nil, table: nil)
        if value != self {
            return value
        }
        return callerBundle.localizedString(forKey: self, value: self, table: nil)
    }
}
