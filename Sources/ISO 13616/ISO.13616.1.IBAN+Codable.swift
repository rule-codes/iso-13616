#if !hasFeature(Embedded)
    extension ISO.`13616`.`1`.IBAN: Codable {

        public init(from decoder: any Decoder) throws {
            try self.init(try decoder.singleValueContainer().decode(String.self))
        }

        public func encode(to encoder: any Encoder) throws {
            var container = encoder.singleValueContainer()
            try container.encode(value)
        }
    }
#endif
