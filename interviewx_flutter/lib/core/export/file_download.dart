import 'dart:typed_data';

import 'file_download_stub.dart' if (dart.library.js_interop) 'file_download_web.dart' as impl;

/// Saves [bytes] as a file through the browser's download mechanism.
/// Returns false where downloads are not supported (anything but the web).
bool downloadBytes(String filename, Uint8List bytes, String mimeType) =>
    impl.downloadBytes(filename, bytes, mimeType);
