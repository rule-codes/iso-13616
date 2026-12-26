import ISO_13616
import Testing

@Suite
struct `ISO.13616 Tests` {
    @Test
    func `the family's namespace is named by its number`() {
        #expect("\(ISO.`13616`.self)" == "`13616`")
    }

    @Test
    func `the registry holds 89 countries`() {
        #expect(ISO.`13616`.Registry.bban.count == 89)
    }

    @Test
    func `a structure's length is the sum of its runs`() throws {
        let german = try #require(ISO.`13616`.Registry.bban["DE"])
        let british = try #require(ISO.`13616`.Registry.bban["GB"])
        #expect(ISO.`13616`.Registry.length(of: german) == 18)
        #expect(ISO.`13616`.Registry.length(of: british) == 18)
        #expect(ISO.`13616`.Registry.length(of: []) == 0)
    }

    @Test(arguments: [
        ("GB", "WEST12345698765432", true),
        ("GB", "WE5T12345698765432", false),
        ("GB", "WEST1234569876543A", false),
        ("GB", "WEST1234569876543", false),
        ("GB", "WEST123456987654321", false),
        ("GB", "west12345698765432", false),
        ("AD", "12345678ABC123DEF456", true),
        ("AD", "12345678abc123def456", false),
    ])
    func `an account number matches when every run has its characters`(
        country: String,
        account: String,
        matches: Bool
    ) throws {
        let structure = try #require(ISO.`13616`.Registry.bban[country])
        #expect(ISO.`13616`.Registry.matches(account[...], structure) == matches)
    }
}
