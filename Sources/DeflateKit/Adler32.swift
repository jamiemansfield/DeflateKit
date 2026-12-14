internal import CLibdeflate

public struct Adler32 {
    public private(set) var value: UInt32 = 1

    public init() {
    }

    public mutating func update(_ input: Span<UInt8>) {
        value = input.withUnsafeBytes { inputBuffer in
            libdeflate_adler32(
                value,
                inputBuffer.baseAddress, inputBuffer.count,
            )
        }
    }

    public static func checksum(_ input: Span<UInt8>) -> UInt32 {
        var adler = Self()
        adler.update(input)
        return adler.value
    }
}
