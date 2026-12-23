extension ISO.`13616`.`1`.IBAN {
    public var check: Substring {
        value.dropFirst(2).prefix(2)
    }

    public var bban: Substring {
        value.dropFirst(4)
    }

    public var paper: String {
        var paper = ""
        paper.reserveCapacity(value.utf8.count + value.utf8.count / 4)
        for (offset, character) in value.enumerated() {
            if offset > 0, offset.isMultiple(of: 4) { paper.append(" ") }
            paper.append(character)
        }
        return paper
    }
}
