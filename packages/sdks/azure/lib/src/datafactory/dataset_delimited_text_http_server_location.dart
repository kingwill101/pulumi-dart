// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetDelimitedTextHttpServerLocation({
  /// Is the `filename` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicFilenameEnabled,

  /// Is the `path` using dynamic expression, function or system variables? Defaults to `false`.
  final pulumi.Input<bool?>? dynamicPathEnabled,

  /// The filename of the file on the web server.
  required final pulumi.Input<String> filename,

  /// The folder path to the file on the web server.
  required final pulumi.Input<String> path,

  /// The base URL to the web server hosting the file.
  required final pulumi.Input<String> relativeUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicFilenameEnabled': ?dynamicFilenameEnabled,
      'dynamicPathEnabled': ?dynamicPathEnabled,
      'filename': filename,
      'path': path,
      'relativeUrl': relativeUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicFilenameEnabled: pulumi.decodeOptionalInput(
        map['dynamicFilenameEnabled'],
        pulumi.decodeBool,
      ),
      dynamicPathEnabled: pulumi.decodeOptionalInput(
        map['dynamicPathEnabled'],
        pulumi.decodeBool,
      ),
      filename: pulumi.decodeInput(map['filename'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      relativeUrl: pulumi.decodeInput(map['relativeUrl'], pulumi.decodeString),
    );
  }
}
