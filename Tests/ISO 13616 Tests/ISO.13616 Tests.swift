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
}
