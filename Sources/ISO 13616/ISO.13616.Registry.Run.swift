extension ISO.`13616`.Registry {
    public struct Run: Sendable {
        public let count: Int

        public let kind: ISO.`13616`.Registry.Run.Kind

        internal init(_ count: Int, _ kind: ISO.`13616`.Registry.Run.Kind) {
            self.count = count
            self.kind = kind
        }
    }
}

extension ISO.`13616`.Registry.Run: Swift.Equatable {}
extension ISO.`13616`.Registry.Run: Swift.Hashable {}
