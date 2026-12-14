internal import CLibdeflate

public struct CRC32 {
    public private(set) var value: UInt32 = 0

    public init() {
    }

    public mutating func update(_ input: Span<UInt8>) {
        value = input.withUnsafeBytes { inputBuffer in
            libdeflate_crc32(
                value,
                inputBuffer.baseAddress, inputBuffer.count,
            )
        }
    }

    public static func checksum(_ input: Span<UInt8>) -> UInt32 {
        var crc = Self()
        crc.update(input)
        return crc.value
    }
}
