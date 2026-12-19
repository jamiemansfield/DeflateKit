internal import CLibdeflate

public enum CompressionFormat {
    case deflate
    case gzip
    case zlib
}

extension CompressionFormat {
    internal func compressBound(_ compressor: OpaquePointer, for size: Int) -> Int {
        switch self {
        case .deflate:
            libdeflate_deflate_compress_bound(compressor, size)
        case .gzip:
            libdeflate_gzip_compress_bound(compressor, size)
        case .zlib:
            libdeflate_zlib_compress_bound(compressor, size)
        }
    }

    internal func compress(
        _ compressor: OpaquePointer,
        input inputBuffer: UnsafeRawBufferPointer,
        output outputBuffer: UnsafeMutableRawBufferPointer,
    ) -> Int {
        switch self {
        case .deflate:
            libdeflate_deflate_compress(
                compressor,
                inputBuffer.baseAddress, inputBuffer.count,
                outputBuffer.baseAddress, outputBuffer.count,
            )
        case .gzip:
            libdeflate_gzip_compress(
                compressor,
                inputBuffer.baseAddress, inputBuffer.count,
                outputBuffer.baseAddress, outputBuffer.count,
            )
        case .zlib:
            libdeflate_zlib_compress(
                compressor,
                inputBuffer.baseAddress, inputBuffer.count,
                outputBuffer.baseAddress, outputBuffer.count,
            )
        }
    }
}

extension CompressionFormat {
    internal func decompress(
        _ decompressor: OpaquePointer,
        input inputBuffer: UnsafeRawBufferPointer,
        output outputBuffer: UnsafeMutableRawBufferPointer,
        bytesWritten: UnsafeMutablePointer<Int>?,
    ) -> libdeflate_result {
        switch self {
        case .deflate:
            libdeflate_deflate_decompress(
                decompressor,
                inputBuffer.baseAddress, inputBuffer.count,
                outputBuffer.baseAddress, outputBuffer.count,
                bytesWritten
            )
        case .gzip:
            libdeflate_gzip_decompress(
                decompressor,
                inputBuffer.baseAddress, inputBuffer.count,
                outputBuffer.baseAddress, outputBuffer.count,
                bytesWritten
            )
        case .zlib:
            libdeflate_zlib_decompress(
                decompressor,
                inputBuffer.baseAddress, inputBuffer.count,
                outputBuffer.baseAddress, outputBuffer.count,
                bytesWritten
            )
        }
    }
}
