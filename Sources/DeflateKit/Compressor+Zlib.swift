internal import CLibdeflate

extension Compressor {
    public func zlibCompressBound(for size: Int) -> Int {
        libdeflate_zlib_compress_bound(handle, size)
    }

    public func zlibCompress(
        _ input: Span<UInt8>,
        into output: inout MutableSpan<UInt8>,
    ) -> Int? {
        let result = input.withUnsafeBytes { inputBuffer in
            output.withUnsafeMutableBytes { outputBuffer in
                libdeflate_zlib_compress(
                    handle,
                    inputBuffer.baseAddress, inputBuffer.count,
                    outputBuffer.baseAddress, outputBuffer.count,
                )
            }
        }

        return result == 0 ? nil : result
    }
}
