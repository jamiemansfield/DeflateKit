internal import CLibdeflate

extension Decompressor {
    public func deflateDecompress(
        _ input: Span<UInt8>,
        into output: inout MutableSpan<UInt8>,
    ) throws(DecompressionError) -> Int {
        var bytesWritten = 0

        let result = input.withUnsafeBytes { inputBuffer in
            output.withUnsafeMutableBytes { outputBuffer in
                libdeflate_deflate_decompress(
                    handle,
                    inputBuffer.baseAddress, inputBuffer.count,
                    outputBuffer.baseAddress, outputBuffer.count,
                    &bytesWritten
                )
            }
        }

        switch result {
        case LIBDEFLATE_SUCCESS:
            return bytesWritten

        case LIBDEFLATE_BAD_DATA:
            throw .badData

        case LIBDEFLATE_INSUFFICIENT_SPACE:
            throw .insufficientSpace

        default:
            fatalError("Unexpected decompression result: \(result)")
        }
    }
}
