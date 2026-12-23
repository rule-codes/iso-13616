extension ISO.`13616`.`1`.IBAN {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalidCharacter
        case invalidGrouping
        case unregisteredCountry(String)
        case invalidLength(country: String, expected: Int, found: Int)
        case invalidCheckDigits(String)
        case invalidStructure
        case invalidChecksum
    }
}

extension ISO.`13616`.`1`.IBAN.Error: Swift.Hashable {}
