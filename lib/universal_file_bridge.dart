/// Emits chunks unchanged, cancelling the input if the byte limit is exceeded.
/// Progress counts accepted bytes. Discard partial output on errors.
Stream<List<int>> boundedFile(
  Stream<List<int>> source, {
  required int maxBytes,
  int? expectedBytes,
  void Function(int bytes)? onProgress,
}) async* {
  if (maxBytes < 0 || (expectedBytes != null && expectedBytes < 0)) {
    throw ArgumentError('Lengths must be non-negative');
  }
  if (expectedBytes != null && expectedBytes > maxBytes) {
    throw StateError('Declared file size exceeds the limit');
  }
  var count = 0;
  await for (final chunk in source) {
    if (chunk.isEmpty) continue;
    count += chunk.length;
    if (count > maxBytes || (expectedBytes != null && count > expectedBytes)) {
      throw StateError('File exceeds the permitted length');
    }
    onProgress?.call(count);
    yield chunk;
  }
  if (expectedBytes != null && count != expectedBytes) {
    throw StateError('File ended before the declared length');
  }
}
