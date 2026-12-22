extension ISO.`13616`.IBAN.Country {
    @frozen public enum Error: Swift::Error, Equatable {
        case unknown(String)
    }
}

extension ISO.`13616`.IBAN.Country.Error: Swift.Hashable {}
