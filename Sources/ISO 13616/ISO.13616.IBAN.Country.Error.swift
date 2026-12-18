extension ISO.`13616`.IBAN.Country {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case unknown(String)
    }
}
