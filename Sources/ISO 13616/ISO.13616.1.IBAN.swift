extension ISO.`13616`.`1` {
    @frozen public struct IBAN: Sendable, Hashable {
        public let value: String
        public let country: Country
    }
}
