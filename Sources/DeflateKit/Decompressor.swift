internal import CLibdeflate

public final class Decompressor {
    internal let handle: OpaquePointer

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
}
