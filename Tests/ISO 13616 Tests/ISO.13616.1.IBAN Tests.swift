import Foundation
import ISO_3166_1
import Testing

@testable import ISO_13616

enum `ISO.13616.1.IBAN Tests` {}

extension `ISO.13616.1.IBAN Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `ISO.13616.1.IBAN Tests`.Test.Unit {

    @Test
    func `an ISO 3166 code is accepted as a country`() throws {
        #expect(try ISO.`13616`.`1`.IBAN.Country("NL") == .iso3166(ISO.`3166`.`1`.Alpha2("nl")))
        #expect(try ISO.`13616`.`1`.IBAN.Country("nl").value == "NL")
    }

    @Test
    func `XK is accepted as a country of the registry`() throws {
        #expect(try ISO.`13616`.`1`.IBAN.Country("XK") == .registry("XK"))
        #expect(try ISO.`13616`.`1`.IBAN("XK051212012345678906").country.value == "XK")
    }

    @Test
    func `an unknown code is refused as a country`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Country.Error.unknown("QQ")) {
            try ISO.`13616`.`1`.IBAN.Country("QQ")
        }
    }

    @Test
    func `every registry country is accepted as a country`() {
        for code in ISO.`13616`.Registry.bban.keys {
            #expect(throws: Never.self, "\(code)") {
                try ISO.`13616`.`1`.IBAN.Country(code)
            }
        }
    }

    @Test(arguments: [
        "GB82WEST12345698765432",
        "NL91ABNA0417164300",
        "DE89370400440532013000",
        "BE68539007547034",
        "NO9386011117947",
        "MT84MALT011000012345MTLCAST001S",
        "LC55HEMM000100010012001200023015",
        "RU0204452560040702810412345678901",
        "XK051212012345678906",
    ])
    func `known-valid IBANs are accepted`(text: String) throws {
        #expect(try ISO.`13616`.`1`.IBAN(text).value == text)
    }

    @Test
    func `the paper format is accepted and normalized to the electronic format`() throws {
        let iban = try ISO.`13616`.`1`.IBAN("NL91 ABNA 0417 1643 00")
        #expect(iban.value == "NL91ABNA0417164300")
        #expect(iban.paper == "NL91 ABNA 0417 1643 00")
    }

    @Test
    func `the components split the electronic format`() throws {
        let iban = try ISO.`13616`.`1`.IBAN("NL91ABNA0417164300")
        #expect(iban.country.value == "NL")
        #expect(iban.check == "91")
        #expect(iban.bban == "ABNA0417164300")
    }

    @Test
    func `an altered digit fails the checksum`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidChecksum) {
            try ISO.`13616`.`1`.IBAN("GB82WEST12345698765433")
        }
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidChecksum) {
            try ISO.`13616`.`1`.IBAN("NL92ABNA0417164300")
        }
    }

    @Test
    func `transposed digits fail the checksum`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidChecksum) {
            try ISO.`13616`.`1`.IBAN("NL91ABNA0417163400")
        }
    }
}

extension `ISO.13616.1.IBAN Tests`.Test.`Edge Case` {

    @Test
    func `a correct checksum at the wrong length is refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidLength(country: "NL", expected: 18, found: 17)) {
            try ISO.`13616`.`1`.IBAN("NL58ABNA041716430")
        }
    }

    @Test
    func `a correct checksum for an unregistered country is refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.unregisteredCountry("US")) {
            try ISO.`13616`.`1`.IBAN("US07ABNA0417164300")
        }
    }

    @Test
    func `check digits outside 02 to 98 are refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidCheckDigits("00")) {
            try ISO.`13616`.`1`.IBAN("NL00ABNA0417164300")
        }
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidCheckDigits("01")) {
            try ISO.`13616`.`1`.IBAN("NL01ABNA0417164300")
        }
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidCheckDigits("9A")) {
            try ISO.`13616`.`1`.IBAN("NL9AABNA0417164300")
        }
    }

    @Test
    func `check digits 99 are refused even where their MOD 97-10 alias 02 is valid`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidCheckDigits("99")) {
            try ISO.`13616`.`1`.IBAN("NL99ABNA0000000039")
        }
    }

    @Test
    func `a correct checksum over a BBAN of the wrong structure is refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidStructure) {
            try ISO.`13616`.`1`.IBAN("NL7112345678901234")
        }
    }

    @Test
    func `lower-case text is refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidCharacter) {
            try ISO.`13616`.`1`.IBAN("nl91abna0417164300")
        }
    }

    @Test
    func `spaces that do not form groups of four are refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidGrouping) {
            try ISO.`13616`.`1`.IBAN("NL91 ABNA0417 164300")
        }
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidGrouping) {
            try ISO.`13616`.`1`.IBAN("NL91  ABNA 0417 1643 00")
        }
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidGrouping) {
            try ISO.`13616`.`1`.IBAN("NL91 ABNA 0417 1643 00 ")
        }
    }

    @Test
    func `empty text has no registered country`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.unregisteredCountry("")) {
            try ISO.`13616`.`1`.IBAN("")
        }
    }

    @Test
    func `non-ASCII characters are refused`() {
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidCharacter) {
            try ISO.`13616`.`1`.IBAN("NL91ABNA0417164300\u{301}")
        }
    }
}

extension `ISO.13616.1.IBAN Tests`.Test.Unit {

    @Test
    func `the paper and electronic forms of one IBAN are equal and describe as the electronic format`() throws {
        let paper = try ISO.`13616`.`1`.IBAN("NL91 ABNA 0417 1643 00")
        let electronic = try ISO.`13616`.`1`.IBAN("NL91ABNA0417164300")
        #expect(paper == electronic)
        #expect(paper.description == "NL91ABNA0417164300")
        #expect(electronic.paper == "NL91 ABNA 0417 1643 00")
    }

    @Test
    func `an IBAN encodes as one string in the electronic format and decoding checks it`() throws {
        let data = try JSONEncoder().encode(try ISO.`13616`.`1`.IBAN("NL91 ABNA 0417 1643 00"))
        #expect(String(decoding: data, as: UTF8.self) == "\"NL91ABNA0417164300\"")
        #expect(try JSONDecoder().decode(ISO.`13616`.`1`.IBAN.self, from: data).value == "NL91ABNA0417164300")
        #expect(throws: ISO.`13616`.`1`.IBAN.Error.invalidChecksum) {
            try JSONDecoder().decode(ISO.`13616`.`1`.IBAN.self, from: Data("\"NL92ABNA0417164300\"".utf8))
        }
    }

    @Test
    func `the registry holds 89 countries`() {
        #expect(ISO.`13616`.Registry.bban.count == 89)
    }
}

extension `ISO.13616.1.IBAN Tests`.Test.`Edge Case` {

    @Test(arguments: [
        ("nl91  abna", ISO.`13616`.`1`.IBAN.Error.invalidCharacter),
        ("US07  ABNA", .invalidGrouping),
        ("US07ABNA", .unregisteredCountry("US")),
        ("NL00ABNA041716430", .invalidLength(country: "NL", expected: 18, found: 17)),
        ("NL0012345678901234", .invalidCheckDigits("00")),
        ("NL7212345678901234", .invalidStructure),
    ])
    func `checks run in the order characters, spacing, country, length, check digits, structure, checksum`(
        text: String,
        refusal: ISO.`13616`.`1`.IBAN.Error
    ) {
        #expect(throws: refusal) {
            try ISO.`13616`.`1`.IBAN(text)
        }
    }
}
