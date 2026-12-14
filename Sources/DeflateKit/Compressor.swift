internal import CLibdeflate

public final class Compressor {
    internal let handle: OpaquePointer

    public init(
        level: Int = -1,
    ) {
        // NOTE: libdeflate_alloc_compressor returns NULL under 2 circumstances:
        //        - invalid compression level
        //        - out of memory
        precondition((-1...12).contains(level), "Compression level must be between -1 and 12")

        guard let handle = libdeflate_alloc_compressor(Int32(level)) else {
            fatalError("Failed to allocate compressor")
        }

        self.handle = handle
    }

    deinit {
        libdeflate_free_compressor(handle)
    }
}
