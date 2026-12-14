internal import CLibdeflate

public final class Compressor {
    internal let handle: OpaquePointer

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
}
