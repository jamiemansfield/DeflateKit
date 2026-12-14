public enum CompressionLevel {
    case `default`
    case none
    case level(Int)
}

extension CompressionLevel: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        precondition((0...12).contains(value), "Compression level must be between 0 and 12")
        self = value == 0 ? .none : .level(value)
    }
}

extension CompressionLevel {
    internal var libdeflateLevel: Int32 {
        switch self {
        case .default:
            // -1 was introduced in libdeflate 1.26, for compatibility return 6.
            return 6

        case .none:
            return 0

        case .level(let level):
            precondition((1...12).contains(level), "Compression level must be between 1 and 12")
            return Int32(level)
        }
    }
}
