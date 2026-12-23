public import ISO_3166_1

extension ISO.`13616`.`1`.IBAN {
    public enum Country: Sendable, Hashable {
        case iso3166(ISO.`3166`.`1`.Alpha2)
        case registry(String)
    }
}

extension ISO.`13616`.`1`.IBAN.Country {

    public init(_ text: some StringProtocol) throws(ISO.`13616`.`1`.IBAN.Country.Error) {
        let code = text.uppercased()
        if Self.registryCodes.contains(code) {
            self = .registry(code)
            return
        }
        do throws(ISO.`3166`.`1`.Alpha2.Error) {
            self = .iso3166(try ISO.`3166`.`1`.Alpha2(code))
        } catch {
            throw .unknown(code)
        }
    }

    public var value: String {
        switch self {
        case .iso3166(let alpha2): alpha2.value.uppercased()
        case .registry(let code): code
        }
    }

    private static let registryCodes: Set<String> = ["XK"]
}
