internal import CLibdeflate

public final class Decompressor {
    private let handle: OpaquePointer

    public init() {
        // NOTE: libdeflate_alloc_decompressor returns NULL for out of memory
        guard let handle = libdeflate_alloc_decompressor() else {
            fatalError("Failed to allocate decompressor")
        }

        self.handle = handle
    }

    deinit {
        libdeflate_free_decompressor(handle)
    }

    public func decompressUnknownSize(
        _ input: Span<UInt8>,
        into output: inout MutableSpan<UInt8>,
        format: CompressionFormat,
    ) throws(DecompressionError) -> Int {
        var bytesWritten = 0

        let result = input.withUnsafeBytes { inputBuffer in
            output.withUnsafeMutableBytes { outputBuffer in
                format.decompress(
                    handle,
                    input: inputBuffer,
                    output: outputBuffer,
                    bytesWritten: &bytesWritten,
                )
            }
        }

        try checkResult(result)
        return bytesWritten
    }

    public func decompressKnownSize(
        _ input: Span<UInt8>,
        into output: inout MutableSpan<UInt8>,
        format: CompressionFormat,
    ) throws(DecompressionError) {
        let result = input.withUnsafeBytes { inputBuffer in
            output.withUnsafeMutableBytes { outputBuffer in
                format.decompress(
                    handle,
                    input: inputBuffer,
                    output: outputBuffer,
                    bytesWritten: nil,
                )
            }
        }

        try checkResult(result)
    }

    private func checkResult(_ result: libdeflate_result) throws(DecompressionError) {
        switch result {
        case LIBDEFLATE_SUCCESS:
            return

        case LIBDEFLATE_BAD_DATA:
            throw .badData

        case LIBDEFLATE_SHORT_OUTPUT:
            throw .shortOutput

        case LIBDEFLATE_INSUFFICIENT_SPACE:
            throw .insufficientSpace

        default:
            fatalError("Unexpected decompression result: \(result)")
        }
    }
}
