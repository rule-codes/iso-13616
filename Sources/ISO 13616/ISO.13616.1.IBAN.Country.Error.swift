extension ISO.`13616`.`1`.IBAN.Country {
    @frozen public enum Error: Swift::Error, Equatable {
        case unknown(String)
    }
}

extension ISO.`13616`.`1`.IBAN.Country.Error: Swift.Hashable {}
