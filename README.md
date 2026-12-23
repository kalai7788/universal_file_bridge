# universal_file_bridge

Stream selected files without local paths, enforce byte limits and report progress in Dart and Flutter.

## Install from GitHub

Add this entry to your app’s dependencies in pubspec.yaml and run `flutter pub get`. Pin a reviewed commit instead of main for reproducible builds.

~~~yaml
dependencies:
  universal_file_bridge:
    git:
      url: https://github.com/kalai7788/universal_file_bridge.git
      ref: main
~~~

## Using it with [file_picker](https://pub.dev/packages/file_picker)

This is an independent helper. Add the plugin separately and import `package:universal_file_bridge/universal_file_bridge.dart`. The snippet uses app-specific callbacks and assumes the plugin is imported.

~~~dart
final source = file.readStream;
if (source == null) throw StateError('Select with a read stream');
await for (final bytes in boundedFile(source,
    maxBytes: 5 * 1024 * 1024, expectedBytes: file.size)) {
  await uploadChunk(bytes);
}
~~~

Request a read stream when picking the file. Abort the upload and discard partial data on error. Validate the final size on the server too. This cannot limit memory already allocated by the picker.

## Tests

Run `dart pub get` and `dart test` in this repository. See the [test cases](test/universal_file_bridge_test.dart) for executable examples.

[MIT license](LICENSE)
