#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import ISO_13616
    import Testing

    extension Allocations {
        static let text = "DE89370400440532013000"

        @Test
        func `IBAN from text`() {
            let text = Self.text
            Self.record("ISO.`13616`.`1`.IBAN.init(_:)", expected: 3) {
                do throws(ISO.`13616`.`1`.IBAN.Error) { Benchmark.consume(try ISO.`13616`.`1`.IBAN(text)) } catch {}
            }
        }

        @Test
        func `IBAN country from text`() {
            let text = "DE"
            Self.record("ISO.`13616`.`1`.IBAN.Country.init(_:)", expected: 0) {
                do throws(ISO.`13616`.`1`.IBAN.Country.Error) { Benchmark.consume(try ISO.`13616`.`1`.IBAN.Country(text)) } catch {}
            }
        }

        @Test
        func `IBAN country`() throws {
            let iban = try ISO.`13616`.`1`.IBAN(Self.text)
            Self.record("ISO.`13616`.`1`.IBAN.country", expected: 0) { Benchmark.consume(iban.country) }
        }

        @Test
        func `IBAN check`() throws {
            let iban = try ISO.`13616`.`1`.IBAN(Self.text)
            Self.record("ISO.`13616`.`1`.IBAN.check", expected: 0) { Benchmark.consume(iban.check) }
        }

        @Test
        func `IBAN bban`() throws {
            let iban = try ISO.`13616`.`1`.IBAN(Self.text)
            Self.record("ISO.`13616`.`1`.IBAN.bban", expected: 0) { Benchmark.consume(iban.bban) }
        }

        @Test
        func `IBAN paper`() throws {
            let iban = try ISO.`13616`.`1`.IBAN(Self.text)
            Self.record("ISO.`13616`.`1`.IBAN.paper", expected: 1) { Benchmark.consume(iban.paper) }
        }

        @Test
        func `IBAN description`() throws {
            let iban = try ISO.`13616`.`1`.IBAN(Self.text)
            Self.record("ISO.`13616`.`1`.IBAN.description", expected: 0) { Benchmark.consume(iban.description) }
        }

        @Test
        func `IBAN decoded`() {
            let decoder = Single(text: Self.text)
            Self.record("ISO.`13616`.`1`.IBAN.init(from:)", expected: 3) {
                do { Benchmark.consume(try ISO.`13616`.`1`.IBAN(from: decoder)) } catch {}
            }
        }

        @Test
        func `IBAN encoded`() throws {
            let iban = try ISO.`13616`.`1`.IBAN(Self.text)
            let encoder = Single(text: "")
            Self.record("ISO.`13616`.`1`.IBAN.encode(to:)", expected: 0) {
                do { try iban.encode(to: encoder) } catch {}
                Benchmark.consume(iban)
            }
        }
    }

    extension Allocations {
        struct Single: Decoder, Encoder, SingleValueDecodingContainer, SingleValueEncodingContainer {
            let text: String

            var codingPath: [any CodingKey] { [] }

            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy type: Key.Type) throws -> KeyedDecodingContainer<Key> {
                throw DecodingError.typeMismatch(Key.self, .init(codingPath: [], debugDescription: "single value"))
            }

            func unkeyedContainer() throws -> any UnkeyedDecodingContainer {
                throw DecodingError.typeMismatch([String].self, .init(codingPath: [], debugDescription: "single value"))
            }

            func singleValueContainer() -> any SingleValueDecodingContainer { self }

            func decodeNil() -> Bool { false }

            func decode<T: Decodable>(_ type: T.Type) throws -> T {
                guard let value = text as? T else {
                    throw DecodingError.typeMismatch(T.self, .init(codingPath: [], debugDescription: "a string only"))
                }
                return value
            }

            func container<Key: CodingKey>(keyedBy type: Key.Type) -> KeyedEncodingContainer<Key> {
                preconditionFailure("single value")
            }

            func unkeyedContainer() -> any UnkeyedEncodingContainer {
                preconditionFailure("single value")
            }

            func singleValueContainer() -> any SingleValueEncodingContainer { self }

            mutating func encodeNil() {}

            mutating func encode<T: Encodable>(_ value: T) {
                Benchmark.consume(value)
            }
        }
    }
#endif
