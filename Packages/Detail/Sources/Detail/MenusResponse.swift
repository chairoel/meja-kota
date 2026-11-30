public struct MenusResponse: Decodable, Sendable {
    let foods: [MenuItemResponse]?
    let drinks: [MenuItemResponse]?

    public init(foods: [MenuItemResponse]?, drinks: [MenuItemResponse]?) {
        self.foods = foods
        self.drinks = drinks
    }
}
