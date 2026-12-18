internal import CLibdeflate

public final class Compressor {
    private let handle: OpaquePointer

    public init(
        level: CompressionLevel = .default,
    ) {
        // NOTE: libdeflate_alloc_compressor returns NULL under 2 circumstances:
        //        - invalid compression level
        //        - out of memory
        guard let handle = libdeflate_alloc_compressor(level.libdeflateLevel) else {
            fatalError("Failed to allocate compressor")
        }

        self.handle = handle
    }

    deinit {
        libdeflate_free_compressor(handle)
    }

    public func compressBound(for size: Int, format: CompressionFormat) -> Int {
        format.compressBound(handle, for: size)
    }

    public func compress(
        _ input: Span<UInt8>,
        into output: inout MutableSpan<UInt8>,
        format: CompressionFormat,
    ) -> Int? {
        let result = input.withUnsafeBytes { inputBuffer in
            output.withUnsafeMutableBytes { outputBuffer in
                format.compress(handle, input: inputBuffer, output: outputBuffer)
            }
        }

        return result == 0 ? nil : result
    }
}
