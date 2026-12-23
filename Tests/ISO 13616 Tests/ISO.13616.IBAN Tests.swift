import ISO_13616
import Testing

@Suite
struct `ISO.13616.IBAN Tests` {
    @Test
    func `the old paths name the same types as those of part 1`() {
        #expect(ISO.`13616`.IBAN.self == ISO.`13616`.`1`.IBAN.self)
        #expect(ISO.`13616`.IBAN.Country.self == ISO.`13616`.`1`.IBAN.Country.self)
        #expect(ISO.`13616`.IBAN.Country.Error.self == ISO.`13616`.`1`.IBAN.Country.Error.self)
        #expect(ISO.`13616`.IBAN.Error.self == ISO.`13616`.`1`.IBAN.Error.self)
    }

    @Test
    func `an IBAN is read at the old path`() throws {
        #expect(try ISO.`13616`.IBAN("NL91ABNA0417164300").country.value == "NL")
    }
}
