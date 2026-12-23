import 'package:test/test.dart';
import 'package:universal_file_bridge/universal_file_bridge.dart';

void main() {
  test('streams bytes without needing a file path', () async {
    final progress = <int>[];
    final input = Stream.fromIterable([[1, 2], <int>[], [3]]);
    final bytes = boundedFile(input, maxBytes: 3, onProgress: progress.add);
    expect(await bytes.expand((c) => c).toList(), [1, 2, 3]);
    expect(progress, [2, 3]);
  });
  test('rejects overflow and truncation', () async {
    await expectLater(boundedFile(Stream.value([1, 2]), maxBytes: 1).toList(), throwsStateError);
    await expectLater(boundedFile(Stream.value([1]), maxBytes: 3, expectedBytes: 2).toList(), throwsStateError);
  });
}
