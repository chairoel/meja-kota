import Common
import XCTest

final class CommonTextTests: XCTestCase {
    func testIndonesianLoadingTextComesFromTheCommonBundle() throws {
        let bundle = CommonText.resourceBundle
        let path = try XCTUnwrap(bundle.path(forResource: "id", ofType: "lproj"))
        let indonesian = try XCTUnwrap(Bundle(path: path))

        XCTAssertEqual(
            indonesian.localizedString(forKey: CommonText.loadingRestaurants, value: nil, table: nil),
            "Memuat restoran..."
        )
        XCTAssertEqual(
            indonesian.localizedString(forKey: CommonText.retry, value: nil, table: nil),
            "Coba Lagi"
        )
        XCTAssertEqual(
            indonesian.localizedString(forKey: CommonText.restaurantLoadFailed, value: nil, table: nil),
            "Restoran gagal dimuat. Periksa koneksi, lalu coba lagi."
        )
    }
}
